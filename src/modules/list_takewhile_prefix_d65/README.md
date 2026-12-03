# Prefix Take-While Length Bound and Universal Predicate Law (`list_takewhile_prefix_d65`)

> Category: **Verified Data Structures** | Language: **Lean 4.16**

## Overview

Defines a total natural-number take-while operation that returns the longest accepted prefix and proves its length never exceeds the input, that an always-true predicate keeps the whole list, and that the empty input always yields the empty prefix.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) structural recursion that stops at the first failing element` |
| **Space Complexity** | `O(K) retained prefix for K accepted elements` |

## Mathematical & Safety Invariants

- (takeWhileNat p xs).length <= xs.length and takeWhileNat (fun _ => true) xs = xs.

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
