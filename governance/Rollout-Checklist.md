# Rollout Checklist - Intune Enrollment Guard

## Pre-Implementation

- [ ] Review architecture documentation
- [ ] Identify pilot group
- [ ] Communicate changes to stakeholders
- [ ] Backup current configurations
- [ ] Prepare rollback plan

## Implementation Phase

### Enrollment Restrictions
- [ ] Create enrollment restriction policy
- [ ] Configure platform settings
- [ ] Assign to pilot group
- [ ] Test with pilot devices
- [ ] Assign to all users

### Conditional Access
- [ ] Create CA policy in report-only mode
- [ ] Monitor reports for 7 days
- [ ] Enable policy for pilot group
- [ ] Test enrollment scenarios
- [ ] Enable for all users

### Proactive Remediation
- [ ] Upload detection script
- [ ] Upload remediation script
- [ ] Configure schedule (daily)
- [ ] Assign to device groups
- [ ] Monitor remediation reports

## Post-Implementation

- [ ] Monitor enrollment failures
- [ ] Review remediation success rate
- [ ] Collect user feedback
- [ ] Update documentation
- [ ] Conduct CAB review

## Validation

- [ ] Test hybrid-joined device enrollment (should block)
- [ ] Test AAD-joined device enrollment (should allow)
- [ ] Verify zombie enrollment detection
- [ ] Verify remediation execution
- [ ] Confirm CA policy behavior

## Rollback Procedure

1. Disable CA policy
2. Remove enrollment restrictions
3. Disable proactive remediation
4. Communicate status to stakeholders
