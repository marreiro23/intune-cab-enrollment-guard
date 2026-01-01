$Enrollments = Get-ChildItem HKLM:\SOFTWARE\Microsoft\Enrollments -ErrorAction SilentlyContinue |
    Where-Object { $_.GetValue("EnrollmentState") -eq 1 }

$HasWmiBridge = $Enrollments |
    Where-Object { $_.GetValue("ProviderID") -eq "WMI_Bridge_SCCM_Server" }

if ($Enrollments.Count -gt 1 -and $HasWmiBridge) {
    Write-Output "Zombie enrollment detected"
    exit 1
}

exit 0
