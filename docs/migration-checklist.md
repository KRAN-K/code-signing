# Migration checklist (per project)

Android
- [ ] Decide: is the app already installed on devices? Changing the signing key means a one-time uninstall on each device (data is lost unless backed up).
- [ ] Add the Gradle snippet and the three `ANDROID_*` secrets.
- [ ] Build; check the `apksigner` fingerprint matches the other apps.
- [ ] Release with a version bump and note the one-time reinstall in the release notes.

Windows
- [ ] Add the signing step (action or reusable workflow) after the `.exe` is built.
- [ ] Add `WIN_PFX_B64` and `WIN_PFX_PASSWORD` secrets.
- [ ] Release; run `Verify-Signature.ps1` on the downloaded file.
- [ ] Run `Trust-Publisher.cmd` on each PC that should show your publisher name.

Always
- [ ] No keys, `.pfx`, `.jks` or passwords committed (`git log --all -- '*.jks' '*.pfx'` prints nothing).
- [ ] Version number and changelog updated.
