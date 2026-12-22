# Option Alternative Associativity and Identity Laws (`option_alt_assoc_d72`)

> Category: **Verified Functional Programming** | Language: **Lean 4.16**

## Overview

Defines a left-biased Option alternative operation and proves left identity, left blocking, idempotence, and associativity by exhaustive constructor case analysis.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(1) case analysis on the left Option constructor` |
| **Space Complexity** | `O(1) symbolic state` |

## Mathematical & Safety Invariants

- altOpt none b = b, altOpt a a = a, and altOpt (altOpt a b) c = altOpt a (altOpt b c).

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
