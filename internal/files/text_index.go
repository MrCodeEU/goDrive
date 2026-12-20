package files

import (
	"context"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"sync"
	"time"
)

const MaxIndexedTextBytes = 512 * 1024
const pdfTextIndexTimeout = 15 * time.Second

func SupportsTextIndex(previewKind string) bool {
	switch previewKind {
	case "text", "markdown", "pdf":
		return true
	}
	return false
}

// lookupPDFToText resolves the pdftotext binary path once per process lifetime.
var lookupPDFToText = sync.OnceValues(func() (string, error) {
	return exec.LookPath("pdftotext")
})

func ReadTextForIndex(physical string) (string, error) {
	if strings.EqualFold(filepath.Ext(physical), ".pdf") {
		if content, err := extractPDFText(physical); err == nil && content != "" {
			return content, nil
		}
	}
	return readRawText(physical)
}

func extractPDFText(physical string) (string, error) {
	path, err := lookupPDFToText()
	if err != nil {
		return "", err
	}
	ctx, cancel := context.WithTimeout(context.Background(), pdfTextIndexTimeout)
	defer cancel()

	cmd := exec.CommandContext(ctx, path, "-l", "20", physical, "-") // first 20 pages -> stdout
	stdout, err := cmd.StdoutPipe()
	if err != nil {
		return "", err
	}
	cmd.Stderr = io.Discard
	if err := cmd.Start(); err != nil {
		return "", err
	}
	output, readErr := io.ReadAll(io.LimitReader(stdout, MaxIndexedTextBytes+1))
	truncated := len(output) > MaxIndexedTextBytes
	if truncated && cmd.Process != nil {
		_ = cmd.Process.Kill()
	}
	waitErr := cmd.Wait()
	if readErr != nil {
		return "", readErr
	}
	if ctx.Err() != nil {
		return "", ctx.Err()
	}
	if waitErr != nil && !truncated {
		return "", waitErr
	}
	if truncated {
		output = output[:MaxIndexedTextBytes]
	}
	content := strings.ToValidUTF8(string(output), "�")
	return content, nil
}

func readRawText(physical string) (string, error) {
	file, err := os.Open(physical)
	if err != nil {
		return "", err
	}
	defer func() {
		_ = file.Close()
	}()
	content, err := io.ReadAll(io.LimitReader(file, MaxIndexedTextBytes))
	if err != nil {
		return "", err
	}
	return strings.ToValidUTF8(string(content), "�"), nil
}
