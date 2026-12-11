# Boolean Exclusive-Or Involution and Associativity Laws (`bool_xor_group_d69`)

> Category: **Hardware Verification** | Language: **Lean 4.16**

## Overview

Defines exclusive-or from conjunction and negation and proves it is self-annihilating, commutative, and associative, establishing the Boolean XOR group laws used by parity and checksum circuits.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(1) exhaustive finite truth-table case analysis` |
| **Space Complexity** | `O(1) Boolean state` |

## Mathematical & Safety Invariants

- bxor a a = false, bxor a b = bxor b a, and bxor (bxor a b) c = bxor a (bxor b c).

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
