# Target State Matrix

## Device State Combinations

| Scenario | Hybrid Join | AAD Join | Intune Enrolled | Expected Outcome |
|----------|-------------|----------|-----------------|------------------|
| 1 | Yes | No | No | Block Enrollment |
| 2 | Yes | No | Yes (Zombie) | Remediate |
| 3 | No | Yes | Yes | Allow |
| 4 | No | Yes | No | Allow Enrollment |

## Action Matrix
