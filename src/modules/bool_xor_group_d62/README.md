# Exclusive-Or Associativity, Commutativity and Involution Laws (`bool_xor_group_d62`)

> Category: **Verified Boolean Algebra** | Language: **Lean 4.16**

## Overview

Defines a structural exclusive-or gate and proves that it forms an abelian group of exponent two: associative, commutative, self-inverse, and neutral at false.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(1) exhaustive case analysis over the four boolean input pairs` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- bxor (bxor a b) c = bxor a (bxor b c) and bxor a a = false for every a, b, c.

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
