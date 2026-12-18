# Boolean Exclusive-Or Self-Cancellation and Complement Identities (`bool_xor_self_cancel_d71`)

> Category: **Hardware Verification** | Language: **Lean 4.16**

## Overview

Defines exclusive-or from primitive conjunction, negation, and disjunction and proves self-cancellation to false, left and right false identities, and commutativity over all Boolean assignments.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(1) exhaustive finite truth-table case analysis over Boolean inputs` |
| **Space Complexity** | `O(1) Boolean state` |

## Mathematical & Safety Invariants

- xorB a a = false, xorB a false = a, xorB false a = a, and xorB a b = xorB b a.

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
