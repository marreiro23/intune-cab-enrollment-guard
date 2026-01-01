# Remediate-ZombieEnrollment.ps1
# Remediation script to remove zombie Intune enrollments from hybrid-joined devices

try {
    # Verify device is Hybrid Azure AD Joined
    $dsregStatus = dsregcmd /status
    $isHybridJoined = $dsregStatus | Select-String "AzureAdJoined\s*:\s*YES" -Quiet
    $isDomainJoined = $dsregStatus | Select-String "DomainJoined\s*:\s*YES" -Quiet
    
    if (-not ($isHybridJoined -and $isDomainJoined)) {
        Write-Output "Device is not hybrid-joined. Remediation not applicable."
        exit 0
    }
    
    # Remove Intune enrollment
    $enrollmentPath = "HKLM:\SOFTWARE\Microsoft\Enrollments"
    $enrollments = Get-ChildItem -Path $enrollmentPath -ErrorAction SilentlyContinue
    
    $removed = $false
    foreach ($enrollment in $enrollments) {
        $providerID = (Get-ItemProperty -Path $enrollment.PSPath -Name "ProviderID" -ErrorAction SilentlyContinue).ProviderID
        if ($providerID -eq "MS DM Server") {
            # Remove enrollment registry keys
            Remove-Item -Path $enrollment.PSPath -Recurse -Force
            Write-Output "Removed Intune enrollment: $($enrollment.PSChildName)"
            $removed = $true
        }
    }
    
    if ($removed) {
        Write-Output "Zombie enrollment remediated successfully"
        exit 0
    }
    else {
        Write-Output "No Intune enrollment found to remove"
        exit 0
    }
}
catch {
    Write-Error "Remediation failed: $($_.Exception.Message)"
    exit 1
}
