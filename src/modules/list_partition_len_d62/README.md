# Two-Way List Partition Length Conservation and Routing Proof (`list_partition_len_d62`)

> Category: **Verified Data Structures** | Language: **Lean 4.16**

## Overview

Splits a natural-number list into accepted and rejected halves using a decidable predicate while proving that the two output lengths always sum to the input length.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) single structural pass over the input list` |
| **Space Complexity** | `O(N) reconstructed output lists` |

## Mathematical & Safety Invariants

- (partN p xs).1.length + (partN p xs).2.length = xs.length for every predicate p and list xs.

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
