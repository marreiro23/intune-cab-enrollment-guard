$Log = "C:\Windows\Temp\Intune_Remediation.log"
"[$(Get-Date)] Remediation started" | Out-File $Log -Append

Stop-Service CcmExec -Force -ErrorAction SilentlyContinue
Set-Service CcmExec -StartupType Disabled -ErrorAction SilentlyContinue

$PolicyPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\MDM"
if (!(Test-Path $PolicyPath)) {
    New-Item -Path $PolicyPath -Force | Out-Null
}

New-ItemProperty `
  -Path $PolicyPath `
  -Name DisableMdmEnrollment `
  -Value 1 `
  -PropertyType DWord `
  -Force

"System reset triggered" | Out-File $Log -Append
systemreset -factoryreset
