# Natural Subtraction Cancellation and Predecessor Bounds (`nat_sub_cancel_d67`)

> Category: **Verified Number Theory** | Language: **Lean 4.16**

## Overview

Proves the two truncated subtraction cancellation laws for naturals and bounds the predecessor of any positive number from above by the number itself.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(1) constant-time truncated subtraction` |
| **Space Complexity** | `O(1) symbolic state` |

## Mathematical & Safety Invariants

- a + b - b = a, b <= a implies a - b + b = a, and n - 1 <= n.

## Module Architecture

| File | Lifecycle Role |
| :--- | :--- |
| `Types.lean` | Stage 01 |
| `Errors.lean` | Stage 02 |
| `Contract.lean` | Stage 03 |
| `Core.lean` | Stage 04 |
| `Validation.lean` | Stage 05 |
| `FastPath.lean` | Stage 06 |
| `Soundness.lean` | Stage 07 |
| `Invariants.lean` | Stage 08 |
| `UnitTests.lean` | Stage 09 |
| `PropertyTests.lean` | Stage 10 |
| `Decidability.lean` | Stage 11 |
| `README.md` | Stage 12 |

## Verification & Execution Example

```text
for f in Types.lean Errors.lean Contract.lean Core.lean Validation.lean FastPath.lean Soundness.lean Invariants.lean UnitTests.lean PropertyTests.lean Decidability.lean; do lean "$f" || exit 1; done
```

---
© 2026 Igor Kan
