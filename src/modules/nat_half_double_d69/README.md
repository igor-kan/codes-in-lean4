# Natural Halving Doubling Identity and Remainder Bound (`nat_half_double_d69`)

> Category: **Verified Number Theory** | Language: **Lean 4.16**

## Overview

Proves that doubling the integer half of a natural plus its remainder modulo two reconstructs the original value, that the remainder is bounded by two, and that every natural is even or leaves remainder one.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(1) constant-time division and remainder specification` |
| **Space Complexity** | `O(1) symbolic state` |

## Mathematical & Safety Invariants

- 2 * (n / 2) + n % 2 = n, n % 2 < 2, and n % 2 = 0 or n % 2 = 1.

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
