# Natural GCD Symmetry, Idempotence and Scaling Laws (`nat_gcd_scale_symm_d72`)

> Category: **Verified Number Theory** | Language: **Lean 4.16**

## Overview

Certifies core greatest-common-divisor identities for natural numbers: zero annihilation, self idempotence, commutativity, and homogeneity under multiplication by a common factor.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(log min(a, b)) Euclidean reduction inside verified Nat.gcd lemmas` |
| **Space Complexity** | `O(1) proof witness state` |

## Mathematical & Safety Invariants

- Nat.gcd n 0 = n, Nat.gcd a b = Nat.gcd b a, and Nat.gcd (k * a) (k * b) = k * Nat.gcd a b.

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
