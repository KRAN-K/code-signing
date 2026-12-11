# Changelog

## v1.0
- Composite action `actions/sign-windows` (osslsigncode on Linux, with timestamp fallbacks and verification).
- Reusable workflow `.github/workflows/sign-windows.yml`.
- Scripts: `New-WindowsCert.ps1`, `Trust-Publisher.ps1/.cmd`, `Verify-Signature.ps1`, `new-android-keystore.sh`.
- Android: shared-keystore Gradle snippet and CI example with `apksigner` verification.
- Example for public-trust signing with Azure Artifact Signing.
- Docs: what is and is not fixed, Windows, Android, public trust, migration checklist.
