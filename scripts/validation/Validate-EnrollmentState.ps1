# Validate-EnrollmentState.ps1
# Validation script to check device enrollment state and configuration

[CmdletBinding()]
param()

function Get-DeviceJoinStatus {
    $dsregStatus = dsregcmd /status
    
    $status = @{
        DomainJoined = $dsregStatus | Select-String "DomainJoined\s*:\s*YES" -Quiet
        AzureAdJoined = $dsregStatus | Select-String "AzureAdJoined\s*:\s*YES" -Quiet
        WorkplaceJoined = $dsregStatus | Select-String "WorkplaceJoined\s*:\s*YES" -Quiet
    }
    
    return $status
}

function Get-IntuneEnrollmentStatus {
    $enrollmentPath = "HKLM:\SOFTWARE\Microsoft\Enrollments"
    
    if (-not (Test-Path $enrollmentPath)) {
        return $false
    }
    
    $enrollments = Get-ChildItem -Path $enrollmentPath -ErrorAction SilentlyContinue
    
    foreach ($enrollment in $enrollments) {
        $providerID = (Get-ItemProperty -Path $enrollment.PSPath -Name "ProviderID" -ErrorAction SilentlyContinue).ProviderID
        if ($providerID -eq "MS DM Server") {
            return $true
        }
    }
    
    return $false
}

# Main validation
Write-Host "=== Device Enrollment State Validation ===" -ForegroundColor Cyan
Write-Host ""

$joinStatus = Get-DeviceJoinStatus
$intuneEnrolled = Get-IntuneEnrollmentStatus

Write-Host "Join Status:" -ForegroundColor Yellow
Write-Host "  Domain Joined: $($joinStatus.DomainJoined)"
Write-Host "  Azure AD Joined: $($joinStatus.AzureAdJoined)"
Write-Host "  Workplace Joined: $($joinStatus.WorkplaceJoined)"
Write-Host ""

Write-Host "Intune Enrollment: $intuneEnrolled" -ForegroundColor Yellow
Write-Host ""

# Determine device state
if ($joinStatus.DomainJoined -and $joinStatus.AzureAdJoined) {
    Write-Host "Device State: Hybrid Azure AD Joined" -ForegroundColor Green
    
    if ($intuneEnrolled) {
        Write-Host "WARNING: Zombie enrollment detected!" -ForegroundColor Red
        Write-Host "Action Required: Remove Intune enrollment from hybrid-joined device" -ForegroundColor Red
    }
}
elseif ($joinStatus.AzureAdJoined -and -not $joinStatus.DomainJoined) {
    Write-Host "Device State: Azure AD Joined" -ForegroundColor Green
    
    if ($intuneEnrolled) {
        Write-Host "Status: Device is properly enrolled in Intune" -ForegroundColor Green
    }
    else {
        Write-Host "Status: Device can be enrolled in Intune" -ForegroundColor Yellow
    }
}
elseif ($joinStatus.DomainJoined -and -not $joinStatus.AzureAdJoined) {
    Write-Host "Device State: Domain Joined Only" -ForegroundColor Yellow
}
else {
    Write-Host "Device State: Not Joined" -ForegroundColor Yellow
}
