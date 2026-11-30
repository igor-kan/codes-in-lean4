# De Morgan Dualities and Boolean Double-Negation Involutions (`bool_de_morgan_dual_d63`)

> Category: **Verified Boolean Algebra** | Language: **Lean 4.16**

## Overview

Defines conjunction, disjunction, and negation as structural boolean gates and proves both De Morgan dualities together with double-negation elimination and conjunction commutativity.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(1) exhaustive case analysis over the four boolean input pairs` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- bnot (band a b) = bor (bnot a) (bnot b) and bnot (bnot a) = a for every a and b.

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
