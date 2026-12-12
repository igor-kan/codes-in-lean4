# Boolean Absorption and Distributive Lattice Laws (`bool_absorption_laws_d70`)

> Category: **Hardware Verification** | Language: **Lean 4.16**

## Overview

Proves the absorption identities a && (a || b) = a and a || (a && b) = a together with left-distribution of conjunction over disjunction, establishing the distributive lattice structure used by gate minimization.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(1) exhaustive finite truth-table case analysis` |
| **Space Complexity** | `O(1) Boolean state` |

## Mathematical & Safety Invariants

- and_absorb a b = a, or_absorb a b = a, and a && (b || c) = (a && b) || (a && c).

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
