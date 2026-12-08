# Pairwise Zip Length Bounded by Both Inputs and Empty Law (`list_zip_length_min_d66`)

> Category: **Verified Data Structures** | Language: **Lean 4.16**

## Overview

Defines a pairwise natural-number zip that stops at the shorter input and proves its length is bounded by the left length, by the right length, and that zipping into an empty left list yields the empty pair list.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(min(N, M)) lock-step structural recursion over both lists` |
| **Space Complexity** | `O(min(N, M)) paired output list` |

## Mathematical & Safety Invariants

- (zipMin xs ys).length <= xs.length and (zipMin xs ys).length <= ys.length.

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
