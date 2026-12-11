# code-signing

A small, reusable code-signing setup for GitHub Actions. No keys live in this repo.

**Version:** see [VERSION](VERSION) · [CHANGELOG](CHANGELOG.md)

## What it gives you

| Platform | What you get | Cost |
|---|---|---|
| Windows `.exe` / `.dll` / `.msi` | Self-signed signature with your chosen publisher name, applied in CI. Install the public `.cer` on a PC and Windows shows that name instead of "Unknown publisher". | Free |
| Windows, public trust | Optional upgrade: signatures that every PC trusts (Azure Artifact Signing, SignPath, or a paid certificate). Same workflow shape. | See [docs/public-trust.md](docs/public-trust.md) |
| Android `.apk` | One permanent keystore shared by all your apps, wired into Gradle and CI. Any app can update any earlier build in place. | Free |

## Quick start

1. **Windows certificate:** run `scripts/New-WindowsCert.ps1 -Name <PublisherName>` on a Windows PC. Put the `.pfx` (base64) and password into the repository secrets `WIN_PFX_B64` and `WIN_PFX_PASSWORD`. Publish only the `.cer`.
2. **Sign in CI:** add the step from [examples/windows-self-signed.yml](examples/windows-self-signed.yml) to your build.
3. **Trust it on your PCs:** copy the `.cer` next to `scripts/Trust-Publisher.cmd` and run it once as administrator.
4. **Android:** run `scripts/new-android-keystore.sh <name>`, set `ANDROID_KEYSTORE_B64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS` as secrets, add [android/signing.gradle.kts.snippet](android/signing.gradle.kts.snippet) to your app, and use [examples/android-build-and-sign.yml](examples/android-build-and-sign.yml).

Secrets are always set by you in **Settings → Secrets and variables → Actions** on GitHub.

## Honest limits (read this first)

- **A self-signed Windows certificate is trusted only on PCs where you install it.** It fixes "Unknown publisher" on those PCs. It does not by itself remove the SmartScreen "Windows protected your PC" screen for other people's PCs, because SmartScreen also weighs download reputation and certificate trust.
- **An Android signature does not stop Play Protect or "install unknown apps" prompts.** Those come from Google, not from the signature. A shared key gives in-place updates and a stable identity. Getting rid of the warnings is a Google-side matter; see [docs/android.md](docs/android.md) (developer verification).
- **Real, public trust costs money or needs an eligible project.** See [docs/public-trust.md](docs/public-trust.md). If your goal is "installs never get bothered", that page is the one that matters.

## Contents

- `actions/sign-windows` – composite action (use it as a step in your own job)
- `.github/workflows/sign-windows.yml` – reusable workflow (sign an artifact from an earlier job)
- `scripts/` – certificate creation, trust installer, verification, Android keystore creation
- `android/` – Gradle signing snippet
- `examples/` – copy-paste workflows
- `docs/` – Windows, Android, public trust, migration checklist

## Rules

- Never commit `.pfx`, `.p12`, `.jks`, `.keystore`, passwords, or base64 copies of them (`.gitignore` blocks the usual names).
- Keep an offline backup of the Android keystore. Losing it means every app needs a new key.
- Pin the action to a version tag (for example `@v1.0`, once the release exists; `@main` until then) in your projects.

License: MIT
