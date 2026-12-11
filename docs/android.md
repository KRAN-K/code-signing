# Android signing

## One shared, permanent key
Every app signed with the same key can update in place (no uninstall) and shares one identity.

1. Run `scripts/new-android-keystore.sh <name>` (needs a JDK for `keytool`).
2. Back up the `.jks` and its password offline. Never commit them.
3. Add repo secrets `ANDROID_KEYSTORE_B64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`.
4. Add `android/signing.gradle.kts.snippet` to each app and use `examples/android-build-and-sign.yml`.
5. CI prints the certificate fingerprint with `apksigner verify --print-certs`; the fingerprint must be identical across all your apps.

## Important: a signature does not remove install warnings
The "Blocked by Play Protect" and "install unknown apps" prompts are Google behaviours. Signing with a consistent key helps Android treat updates correctly, nothing more.

## Google developer verification (the real route)
Google is rolling out developer verification for apps installed on certified Android devices:
- Verification opened to all developers in 2026.
- Enforcement starts September 2026 in Brazil, Indonesia, Singapore and Thailand, with a wider global rollout from 2027.
- Verified developers can keep distributing by sideloading or any store.
- Unverified apps are still installable by power users through an "advanced flow", with a warning and "Install anyway".
- Free "limited distribution" accounts are planned for students and hobbyists.
- `adb install` stays available for development.

Verification registers your app package names together with your signing key, which is why one permanent shared key matters. Register through Google's Android developer console when it is open to you, and register all apps against the shared key.

Source: Google's "Understanding Android developer verification" support page and the Android Developers Blog post of 19 March 2026.

## On the phone today
Tap "More details" then "Install anyway" on the Play Protect prompt, or turn off "Scan apps with Play Protect" / "Improve harmful app detection" for sideloaded apps in Play Protect settings.
