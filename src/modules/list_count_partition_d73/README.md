# Predicate Count Partition over List Length (`list_count_partition_d73`)

> Category: **Verified Data Structures** | Language: **Lean 4.16**

## Overview

Defines a boolean predicate counting function on natural-number lists and proves that predicate matches plus complement matches partition the list length, together with append additivity.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) structural recursion counting predicate matches per element` |
| **Space Complexity** | `O(N) induction stack along the input list` |

## Mathematical & Safety Invariants

- countP p xs + countP (fun x => !p x) xs = xs.length and countP p (xs ++ ys) = countP p xs + countP p ys.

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
