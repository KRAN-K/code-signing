# Public trust for Windows (the real fix for "blocked" warnings)

These are the options that make other people's PCs trust your signature. Details change; check each provider's page before you apply.

| Option | Cost | Who can use it | Publisher shown |
|---|---|---|---|
| **Azure Artifact Signing** (Microsoft) | About 10 USD/month (Basic) | Individuals in the USA and Canada; organizations in the USA, Canada, EU, UK. Needs identity validation. | Your validated name |
| **SignPath Foundation** | Free | Open-source projects: public repo, OSI license, CI builds, published code-signing policy, MFA on accounts, no proprietary code | "SignPath Foundation" |
| **Traditional OV/EV certificate** (DigiCert, Sectigo, Certum Open Source, etc.) | Roughly 70 EUR to a few hundred USD per year | Worldwide | Your validated name |

Microsoft's own comparison notes that OV certificates and Artifact Signing both build SmartScreen reputation over time, so the first downloads may still show a prompt.

## Using Azure Artifact Signing
1. Create an Azure account, an Artifact Signing account, and finish identity validation.
2. Create a certificate profile (Public Trust).
3. Give a GitHub OIDC identity the role "Artifact Signing Certificate Profile Signer".
4. Add the repo secrets `AZURE_CLIENT_ID`, `AZURE_TENANT_ID`, `AZURE_SUBSCRIPTION_ID`.
5. Copy `examples/windows-artifact-signing.yml`. It runs on a Windows runner (the Microsoft action is Windows-only).

## Using SignPath Foundation
Apply at signpath.org, add the required code-signing policy page to your repo, and follow their GitHub Actions integration. Certificates identify SignPath Foundation as the publisher.
