<#
 Installs a PUBLIC .cer so Windows treats files signed with it as coming from a known publisher.
 Run once per PC, as Administrator. Only the public certificate is imported.
 Usage:  powershell -ExecutionPolicy Bypass -File Trust-Publisher.ps1 [-Cer path\to\file.cer]
 Without -Cer it uses the single .cer file next to this script.
 Undo:   Trust-Publisher.ps1 -Remove
#>
param(
  [string]$Cer,
  [switch]$Remove
)
$ErrorActionPreference = "Stop"
$admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $admin) { throw "Run this as Administrator." }

if (-not $Cer) {
  $found = @(Get-ChildItem -Path $PSScriptRoot -Filter *.cer)
  if ($found.Count -ne 1) { throw "Put exactly one .cer next to this script, or pass -Cer <path>." }
  $Cer = $found[0].FullName
}
$cert = New-Object System.Security.Cryptography.X509Certificates.X509Certificate2($Cer)
Write-Host "Certificate: $($cert.Subject)  thumbprint $($cert.Thumbprint)"

$stores = "TrustedPublisher", "Root"
foreach ($s in $stores) {
  if ($Remove) {
    Get-ChildItem "Cert:\LocalMachine\$s" | Where-Object Thumbprint -eq $cert.Thumbprint | Remove-Item
    Write-Host "Removed from $s"
  } else {
    Import-Certificate -FilePath $Cer -CertStoreLocation "Cert:\LocalMachine\$s" | Out-Null
    Write-Host "Added to $s"
  }
}
