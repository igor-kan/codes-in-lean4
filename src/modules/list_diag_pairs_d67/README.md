# Diagonal Self-Pair Map Length and Projection Identities (`list_diag_pairs_d67`)

> Category: **Verified Data Structures** | Language: **Lean 4.16**

## Overview

Defines a diagonal map that turns each natural into a self pair and proves it preserves the exact input length while its first projection reconstructs the original list.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) structural recursion emitting one self-pair per element` |
| **Space Complexity** | `O(N) paired output list` |

## Mathematical & Safety Invariants

- (diag xs).length = xs.length and (diag xs).map Prod.fst = xs.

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
