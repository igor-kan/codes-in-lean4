# Interval Clamp Containment and Min-Max Absorption Lattice Laws (`nat_clamp_interval_d66`)

> Category: **Verified Order Theory** | Language: **Lean 4.16**

## Overview

Defines an interval clamp as the minimum of the upper bound and the maximum of the lower bound, then proves clamped values stay inside any well-formed interval and records the min-max absorption identities.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(1) two comparisons for clamping a value into a closed interval` |
| **Space Complexity** | `O(1) symbolic state` |

## Mathematical & Safety Invariants

- lo <= clamp lo hi x <= hi whenever lo <= hi, and min a (max a b) = a.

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
