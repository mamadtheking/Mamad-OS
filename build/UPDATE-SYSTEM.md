# Mamad OS — optional update system

## Behaviour
- No forced update or background installation.
- The user starts the checker manually.
- The checker reads the stable-channel manifest from this repository.
- It displays the version and release notes, then asks before downloading.
- It verifies the package SHA-256 and asks again before launching the installer.
- Declining either prompt skips the update.

## Publish a release
1. Build and test a Mamad OS update package on a Windows build machine.
2. Upload the installer to a GitHub Release over HTTPS.
3. Calculate its SHA-256 with: Get-FileHash .\MamadOS-Update.msi -Algorithm SHA256
4. Edit updates/stable.json: set status to released, set the new version, releaseNotes, packageUrl and exact sha256.
5. Commit the manifest. Users who run the checker manually can then see the update.

## Run the checker
Open PowerShell and run:
powershell -ExecutionPolicy Bypass -File .\MamadOS-Updater.ps1

The installer itself may request administrator permission if required.

## Important security notes
- The current manifest is a development template; it advertises no released package.
- SHA-256 detects a corrupted or mismatched download, but does not authenticate the publisher by itself. Before public distribution, sign installers with a trusted code-signing certificate and verify the Authenticode signature in the updater.
- Never publish an update URL or hash until the corresponding package has been built and tested.
- This update checker does not replace Windows Update. Keep Windows security updates available through Windows Update or another supported servicing method.
