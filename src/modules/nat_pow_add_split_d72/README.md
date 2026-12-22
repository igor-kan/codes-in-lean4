# Natural Power Addition Splitting Law (`nat_pow_add_split_d72`)

> Category: **Verified Number Theory** | Language: **Lean 4.16**

## Overview

Defines natural-number exponentiation by structural recursion on the exponent and proves the successor unfolding law, the unit-exponent identity, and the additive exponent splitting law.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(min(m, n)) recursion depth on the exponent via repeated multiplication` |
| **Space Complexity** | `O(n) call stack along the exponent bound` |

## Mathematical & Safety Invariants

- powNat b (m + n) = powNat b m * powNat b n and powNat b 1 = b.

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
