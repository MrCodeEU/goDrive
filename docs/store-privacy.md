# Store Privacy And Review Draft

Use this as the working source for Play Console Data Safety, Apple App Privacy, and reviewer instructions. Replace placeholders before public submission.

## Product Positioning

goDrive is a client for a self-hosted goDrive server. It does not provide hosted cloud storage by itself. Users connect to a server they or their organization control.

## Google Play Data Safety Draft

| Data category | Collected | Shared | Purpose | Notes |
| --- | --- | --- | --- | --- |
| User IDs / account info | Yes | No | App functionality | Username and auth token are sent only to the configured goDrive server. |
| Files and documents | Yes | No | App functionality | Only files selected by the user are uploaded to their configured server. |
| Photos and videos | Yes | No | App functionality | Only selected media is uploaded. |
| App activity | No | No | N/A | No analytics SDK is currently included. |
| Device identifiers | No | No | N/A | No advertising or analytics identifiers are intentionally collected. |
| Crash logs / diagnostics | No | No | N/A | No third-party crash reporting is currently included. |

Security practices:

- Data is encrypted in transit when the configured server uses HTTPS.
- Users can request deletion from their server administrator or delete files through goDrive features.
- The app is not directed at children.

Permission notes:

- `POST_NOTIFICATIONS` is used for Android foreground upload notifications.
- File/media picker access is used so users can select files, photos, and videos for upload.
- Broad storage management is not requested.

## Apple App Privacy Draft

Data linked to the user:

- User content: files, photos, videos, and documents selected for upload to the user-configured server.
- Identifiers: username/authentication token for the configured server.

Data not collected by the app developer:

- The goDrive project does not receive data from self-hosted deployments unless the user chooses a server operated by the project maintainer.
- No third-party analytics or advertising SDK is currently included.

Purpose:

- App functionality only.

Tracking:

- The app does not track users across apps or websites.

## Reviewer Instructions Draft

Use the following reviewer note once a public demo or review server exists:

```text
goDrive is a self-hosted file manager. The app requires a goDrive server URL.

Review server: https://<review-demo.example>
Username: <review-user>
Password: <review-password>

The review server contains disposable demo files only. Testers can browse folders, preview files, upload small files, and inspect the upload queue. Uploaded files may be reset periodically.
```

If no public review server is available, provide a short screencast and clear instructions for running the Docker demo locally.

## Remaining Placeholders

- Public privacy policy URL.
- Support URL.
- Review demo URL and credentials.
- Final confirmation of Android media permission policy.
- Final confirmation that production iOS builds require HTTPS except explicitly documented local development builds.
