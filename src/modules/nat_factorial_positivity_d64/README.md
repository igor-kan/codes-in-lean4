# Recursive Factorial Positivity and Successor Multiplication Law (`nat_factorial_positivity_d64`)

> Category: **Verified Number Theory** | Language: **Lean 4.16**

## Overview

Defines the factorial by structural recursion on the natural order and proves strict positivity, the successor multiplication recurrence, and the at-least-one lower bound for every order.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) linear multiplication chain for order N` |
| **Space Complexity** | `O(1) registers under tail evaluation` |

## Mathematical & Safety Invariants

- 0 < myFact n and 1 <= myFact n for every natural number n.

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
