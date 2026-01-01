# Detect-ZombieEnrollment.ps1
# Detection script for zombie Intune enrollments on hybrid-joined devices

try {
    # Check if device is Hybrid Azure AD Joined
    $dsregStatus = dsregcmd /status
    $isHybridJoined = $dsregStatus | Select-String "AzureAdJoined\s*:\s*YES" -Quiet
    $isDomainJoined = $dsregStatus | Select-String "DomainJoined\s*:\s*YES" -Quiet
    
    if ($isHybridJoined -and $isDomainJoined) {
        # Check if Intune enrolled
        $enrollmentPath = "HKLM:\SOFTWARE\Microsoft\Enrollments"
        $enrollments = Get-ChildItem -Path $enrollmentPath -ErrorAction SilentlyContinue
        
        $intuneEnrolled = $false
        foreach ($enrollment in $enrollments) {
            $providerID = (Get-ItemProperty -Path $enrollment.PSPath -Name "ProviderID" -ErrorAction SilentlyContinue).ProviderID
            if ($providerID -eq "MS DM Server") {
                $intuneEnrolled = $true
                break
            }
        }
        
        if ($intuneEnrolled) {
            Write-Output "Zombie enrollment detected: Device is hybrid-joined and Intune enrolled"
            exit 1 # Detection positive - remediation needed
        }
    }
    
    Write-Output "No zombie enrollment detected"
    exit 0 # Compliant
}
catch {
    Write-Error "Detection failed: $($_.Exception.Message)"
    exit 1
}
