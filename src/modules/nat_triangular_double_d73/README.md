# Triangular Number Sum Closed Form Doubling Law (`nat_triangular_double_d73`)

> Category: **Verified Number Theory** | Language: **Lean 4.16**

## Overview

Defines the recursive sum of the first n natural numbers and proves that doubling this triangular sum reconstructs the product n * (n + 1).

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) structural recursion on the triangular bound computing prefix sums` |
| **Space Complexity** | `O(1) symbolic arithmetic state` |

## Mathematical & Safety Invariants

- 2 * rangeSum n = n * (n + 1) for every natural number n.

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
