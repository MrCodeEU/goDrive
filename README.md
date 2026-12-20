# goDrive

Self-hosted file management for private servers. goDrive keeps your files as normal files on disk, uses SQLite only for rebuildable metadata and operational state, and gives you a web UI plus Android/iOS apps for browsing, previews, search, and resumable uploads.

> Status: pre-release. Core web, backend, demo, and mobile flows are usable, but store publishing, wider physical-device testing, and long-running deployment validation are still in progress. See [Release Readiness](docs/release-readiness.md) and [todo.md](todo.md).

goDrive is intended for small private deployments where you control the server and storage. It is not hosted cloud storage and is not designed as a public multi-tenant SaaS.

## Screenshots

Screenshots are not committed yet. The release asset placeholders live under:

- [Web screenshots](docs/assets/screenshots/web/README.md)
- [Android screenshots](docs/assets/screenshots/android/README.md)
- [iOS screenshots](docs/assets/screenshots/ios/README.md)

Recommended first set:

| Web file browser | Web preview | Mobile files | Upload queue |
| --- | --- | --- | --- |
| `docs/assets/screenshots/web/files.png` | `docs/assets/screenshots/web/preview.png` | `docs/assets/screenshots/android/files.png` | `docs/assets/screenshots/android/upload-queue.png` |

## Features

- Web file browser with list/grid views, breadcrumbs, drag-and-drop upload, search, trash, and admin tools.
- Previews for images, RAW photos, video poster frames, PDFs, Office documents, text, Markdown, and basic 3D files.
- TUS resumable uploads with conflict-safe finalization and persistent client-side queues.
- Android and iOS apps for browsing, previews, uploads, search, and admin actions.
- Filesystem-first storage model: user files remain ordinary files under configured roots.
- Watcher plus reconciliation scanner for changes made outside goDrive, such as SMB, rsync, or shell access.
- WebDAV, CLI operations, webhooks, API keys, and an OpenAPI-documented HTTP API.
- Private-deployment security controls: Argon2id password hashing, CSRF protection for cookie writes, login/auth rate limits, HSTS support, and webhook egress controls.

See the [feature support matrix](docs/feature-support.md) for web, mobile, WebDAV, and CLI parity.

## Quick Start

For local development:

```sh
export GODRIVE_BOOTSTRAP_ADMIN_PASSWORD=change-me
export GODRIVE_DATA_ROOT=/tmp/godrive-data
export GODRIVE_APPDATA_DIR=/tmp/godrive-appdata
export GODRIVE_ADDR=127.0.0.1:8121

make run
make web-dev
```

Open `http://127.0.0.1:5173/files`.

For Docker:

```sh
export GODRIVE_BOOTSTRAP_ADMIN_PASSWORD=change-me
docker compose -f deploy/docker-compose.local.yml up --build
```

Open `http://localhost:8080`.

Published release images are expected at `ghcr.io/mrcodeeu/godrive` on version tags. Until the first public image is published, use the checked-in compose files that build from source. Production compose examples live in [Deployment](docs/getting-started/deployment.md).

## Production Notes

Before using real data:

- Run behind an HTTPS reverse proxy.
- Set `GODRIVE_COOKIE_SECURE=true` for HTTPS-only deployments.
- Back up `/data` and durable appdata, including SQLite state and trash metadata.
- Keep preview cache and incomplete upload staging separate from durable backups where practical.
- Do not expose the service directly to the public internet without rate limits, body-size limits, TLS, and a clear recovery plan.

The intended threat model and manual release gate are documented in [Security Audit Plan](docs/security-audit.md) and [Manual Test Plan](docs/manual-test-plan.md).

## Mobile Apps

Android and iOS clients are in active pre-release testing.

- Android package: `eu.mljr.godrive`
- Current store path: internal testing first, then public review after physical-device upload hardening and privacy materials are complete.
- App release process: [Mobile Store Release](docs/mobile-store-release.md)
- Android metadata and Play listing draft: [Android Release Metadata](docs/android-release-metadata.md)

Development shortcuts:

```sh
make mobile-install
make mobile-test
make mobile-build-android
```

For emulator testing, Android reaches the local backend at `http://10.0.2.2:8121`.

## Documentation

- [Quick Start](docs/getting-started/quick-start.md)
- [Deployment](docs/getting-started/deployment.md)
- [Configuration](docs/getting-started/configuration.md)
- [Architecture](docs/architecture.md)
- [Feature Support](docs/feature-support.md)
- [API Contract](docs/api-contract.md)
- [OpenAPI](docs/openapi.yaml)
- [CLI](docs/features/cli.md)
- [Web UI](docs/features/web-ui.md)
- [Mobile](docs/features/mobile.md)
- [WebDAV](docs/features/webdav.md)
- [Webhooks](docs/features/webhooks.md)
- [Previews](docs/features/previews.md)
- [Release Process](docs/release-process.md)

## Local Checks

Run the normal release gates before publishing or putting real data behind the server:

```sh
make check
make security
make web-e2e
make mobile-test
cd mobile && flutter analyze
```

See [Local CI and GitHub Actions](docs/ci-local.md) for `act` and workflow validation.

## Contributing

Issues and pull requests are welcome once the repository is public. Please read [CONTRIBUTING.md](CONTRIBUTING.md), [SECURITY.md](SECURITY.md), and [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).

goDrive is released under the [MIT License](LICENSE).
