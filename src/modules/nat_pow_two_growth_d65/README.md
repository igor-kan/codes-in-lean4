# Power-of-Two Positivity and Successor Doubling Law (`nat_pow_two_growth_d65`)

> Category: **Verified Number Theory** | Language: **Lean 4.16**

## Overview

Formalizes powers of two and proves strict positivity at every exponent, the successor doubling recurrence, and the at-least-one lower bound for every natural exponent.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(log N) exponentiation by the primitive recursive power operation` |
| **Space Complexity** | `O(1) symbolic state` |

## Mathematical & Safety Invariants

- 0 < 2 ^ n, 2 ^ (n + 1) = 2 * 2 ^ n, and 1 <= 2 ^ n for every natural number n.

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
