<# Shows who signed a file. Usage: Verify-Signature.ps1 path\to\file.exe #>
param([Parameter(Mandatory)][string]$Path)
$s = Get-AuthenticodeSignature -FilePath $Path
$s | Format-List Status, StatusMessage, @{n="Publisher";e={$_.SignerCertificate.Subject}}, @{n="Timestamp";e={$_.TimeStamperCertificate.Subject}}
