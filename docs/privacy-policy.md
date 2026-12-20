# goDrive Privacy Policy Draft

Last updated: 2026-05-30

goDrive is a self-hosted file manager. The mobile apps and web UI connect to a goDrive server chosen by the user or organization. The goDrive project does not operate hosted storage for users by default.

## Data Processed By The App

Depending on how you use goDrive, the app may process:

- Server URL and login credentials used to connect to your own goDrive server.
- Authentication tokens issued by your goDrive server.
- File and folder names returned by your server.
- Files, photos, videos, and documents that you choose to upload.
- Preview metadata returned by your server, such as file type, size, modified time, and optional EXIF fields.
- Upload queue state stored on the device so interrupted uploads can resume or fail clearly.

## Where Data Is Stored

User files are stored on the goDrive server configured by the user or administrator. The mobile app stores only local operational state needed for login and uploads, such as the server URL, token/session state, and upload queue metadata.

The goDrive project does not receive, host, sell, or share user files from self-hosted deployments.

## Permissions

goDrive may request access to files, photos, videos, camera, or notifications:

- Files/photos/videos: lets the user select content to upload to their goDrive server.
- Camera/microphone: lets the user capture media for upload when supported by platform pickers.
- Notifications: allows Android foreground upload notifications for long-running background-friendly uploads.

goDrive does not request broad device storage management permission.

## Network Connections

The app connects to the server URL entered by the user. Production deployments should use HTTPS. Local HTTP may be used only for development or private LAN testing.

## Analytics And Advertising

goDrive does not include third-party advertising SDKs or analytics SDKs in the current app.

## Deleting Data

Files are deleted from the configured goDrive server through the app or server UI. Local app state can be cleared by logging out or uninstalling the app. Server administrators are responsible for backups, retention, and deletion policies on their own deployment.

## Contact

Support URL and contact address are not final. Before public store submission, replace this section with the real support URL and privacy contact.
