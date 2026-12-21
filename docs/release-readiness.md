# Release Readiness

goDrive is pre-release. This page summarizes the remaining gates before public project release and mobile store submission.

## Before Public Screenshots

- Automated gates pass: `make check`, `make security`, `make web-e2e`, `make mobile-test`, and `cd mobile && flutter analyze`.
- Demo data is disposable, representative, and free of private or copyrighted material.
- Screenshot flows are verified on the same build type used for release materials.
- Mobile upload flows are tested on physical Android hardware.

## Before First Public Release

- Run and record the full [manual test plan](manual-test-plan.md).
- Run the security gate in [Security Audit Plan](security-audit.md) and close all critical/high findings.
- Verify Docker deployment and preview tooling in a fresh container.
- Verify reverse-proxy HTTPS deployment with `GODRIVE_COOKIE_SECURE=true`.
- Run large-tree/indexing performance smoke tests.
- Confirm no secrets, local databases, generated scratch files, or private paths are committed.
- Finalize release notes in [CHANGELOG.md](https://github.com/MrCodeEU/goDrive/blob/main/CHANGELOG.md).

## Mobile Store Blockers

- Harden Android background uploads on physical devices: large files, large batches, network interruption, app backgrounding, app kill, reboot, and notification permission denial.
- Finish iOS production signing, signed IPA export, and TestFlight upload flow.
- Review and publish the draft privacy materials in [Privacy Policy Draft](privacy-policy.md) and [Store Privacy And Review Draft](store-privacy.md), then replace support/reviewer placeholders.
- Generate final screenshots under `docs/assets/screenshots/` and store-specific assets under the eventual store asset directory.

The detailed task list remains in [todo.md](https://github.com/MrCodeEU/goDrive/blob/main/todo.md).
