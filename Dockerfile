FROM node:26-alpine AS web
WORKDIR /src/web
COPY web/package.json web/package-lock.json ./
RUN npm ci
COPY web/ ./
COPY assets/ ../assets/
COPY internal/server/static/ ../internal/server/static/
RUN npm run build

FROM golang:1.27-alpine AS build
WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY . .
COPY --from=web /src/internal/server/static/ ./internal/server/static/
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /godrive ./cmd/godrive

FROM debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    ffmpeg \
    libvips-tools \
    libreoffice \
    poppler-utils \
    && rm -rf /var/lib/apt/lists/*
RUN groupadd --system --gid 10001 godrive \
    && useradd --system --uid 10001 --gid godrive --home-dir /nonexistent --shell /usr/sbin/nologin godrive \
    && mkdir -p /data /appdata /tmp/godrive \
    && chown -R 10001:10001 /data /appdata /tmp/godrive

COPY --from=build /godrive /usr/local/bin/godrive

VOLUME ["/data", "/appdata"]
EXPOSE 8080

ENV HOME=/tmp
ENV TMPDIR=/tmp
ENV GODRIVE_ADDR=0.0.0.0:8080
ENV GODRIVE_DATA_ROOT=/data
ENV GODRIVE_APPDATA_DIR=/appdata
ENV GODRIVE_DB_PATH=/appdata/godrive.sqlite
ENV GODRIVE_UPLOAD_DIR=/appdata/uploads
ENV GODRIVE_PREVIEW_DIR=/appdata/previews
ENV GODRIVE_TRASH_DIR=/appdata/trash
ENV GODRIVE_BOOTSTRAP_ADMIN_USER=admin
ENV GODRIVE_COOKIE_SECURE=true
ENV GODRIVE_ENABLE_WATCHER=true
ENV GODRIVE_RECONCILE_INTERVAL=24h
ENV GODRIVE_UPLOAD_TTL=48h
ENV GODRIVE_WEBHOOK_WORKERS=4
ENV GODRIVE_PREVIEW_WORKERS=0

USER 10001:10001
ENTRYPOINT ["/usr/local/bin/godrive"]
