# Conditional Access - Intune Enrollment Guard

## Policy Configuration

### Name
`CA-INTUNE-ENROLLMENT-GUARD`

### Purpose
Enforce device compliance requirements during Intune enrollment

### Assignments

#### Users
- **Include**: All users
- **Exclude**: Break-glass accounts, Service accounts

#### Cloud Apps
- Microsoft Intune Enrollment

### Conditions

#### Device Platforms
- Windows

### Access Controls

#### Grant
- Require device to be marked as compliant
- Require Hybrid Azure AD joined device (exclude)

### Session Controls
None

## Implementation Notes

## Validation Steps
