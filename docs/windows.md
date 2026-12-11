# Windows signing

## One-time setup
1. On a Windows PC, in PowerShell: `.\scripts\New-WindowsCert.ps1 -Name <PublisherName>` (optional `-Years`). It creates `<name>.pfx`, `<name>.cer`, and a base64 text file.
2. In your GitHub repo: **Settings → Secrets and variables → Actions** → add `WIN_PFX_B64` (contents of the base64 file) and `WIN_PFX_PASSWORD`. Delete the base64 file afterwards.
3. Store the `.pfx` and its password in an offline backup. Never commit them.
4. Publish the `.cer` (it is public).

## Sign in CI
Use the composite action (see `examples/windows-self-signed.yml`) or the reusable workflow. The action decodes the key into a temporary folder, signs with SHA-256 and an RFC 3161 timestamp (so the signature stays valid after the certificate expires), verifies the result, and deletes the key.

## Trust on a PC
Run `scripts/Trust-Publisher.cmd` (or the `.ps1`) as administrator with the `.cer` next to it. It adds the public certificate to Trusted Publishers and Trusted Root for that PC. Undo with `Trust-Publisher.ps1 -Remove`.
Check a file: `.\scripts\Verify-Signature.ps1 path\to\file.exe` should show `Valid` and your publisher name.

## Why SmartScreen can still appear
SmartScreen looks at the file's download reputation as well as the signature. A certificate that only your PC trusts does not give the file public reputation. For that, see `public-trust.md`.
