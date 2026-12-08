# Prefix Take and Suffix Drop Recombination Identity (`list_take_drop_recombine_d66`)

> Category: **Verified Data Structures** | Language: **Lean 4.16**

## Overview

Defines total take and drop functions and proves the retained prefix length never exceeds the split index and that concatenating the taken prefix with the dropped suffix reconstructs the original list exactly.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K) take recursion plus O(N) drop recursion for split index K` |
| **Space Complexity** | `O(min(K, N)) retained prefix` |

## Mathematical & Safety Invariants

- (takeN k xs).length <= k and takeN k xs ++ dropN k xs = xs.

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
