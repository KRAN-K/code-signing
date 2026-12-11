<#
 Creates a self-signed code-signing certificate and exports:
   <name>.pfx  (PRIVATE - goes only into GitHub secrets + an offline backup, never a repo)
   <name>.cer  (PUBLIC  - safe to publish; used by Trust-Publisher.ps1)
 Usage:  powershell -ExecutionPolicy Bypass -File New-WindowsCert.ps1 -Name <PublisherName> [-Years 5] [-OutDir .]
#>
param(
  [Parameter(Mandatory)][string]$Name,
  [int]$Years = 5,
  [string]$OutDir = (Get-Location).Path
)
$ErrorActionPreference = "Stop"
$cert = New-SelfSignedCertificate -Type CodeSigningCert -Subject "CN=$Name" `
  -KeyAlgorithm RSA -KeyLength 3072 -HashAlgorithm SHA256 `
  -KeyExportPolicy Exportable -CertStoreLocation Cert:\CurrentUser\My `
  -NotAfter (Get-Date).AddYears($Years)

$pw = Read-Host "Choose a password for the .pfx" -AsSecureString
$pfx = Join-Path $OutDir "$Name.pfx"
$cer = Join-Path $OutDir "$Name.cer"
Export-PfxCertificate -Cert $cert -FilePath $pfx -Password $pw | Out-Null
Export-Certificate    -Cert $cert -FilePath $cer | Out-Null

$b64 = Join-Path $OutDir "$Name.pfx.base64.txt"
[Convert]::ToBase64String([IO.File]::ReadAllBytes($pfx)) | Set-Content -NoNewline $b64

Write-Host ""
Write-Host "Created in $OutDir :"
Write-Host "  $Name.cer              PUBLIC  - publish this"
Write-Host "  $Name.pfx              PRIVATE - back up offline, never commit"
Write-Host "  $Name.pfx.base64.txt   PRIVATE - paste into GitHub secret WIN_PFX_B64, then delete"
Write-Host "Set GitHub secret WIN_PFX_PASSWORD to the password you just chose."
Write-Host "Thumbprint: $($cert.Thumbprint)"
