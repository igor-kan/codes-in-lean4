# Element Duplication Length Doubling and Append Distribution (`list_duplicate_each_d65`)

> Category: **Verified Data Structures** | Language: **Lean 4.16**

## Overview

Defines a duplication map that repeats every element twice and proves the output length is exactly twice the input length, that duplication distributes over concatenation, and that the empty list is a fixed point.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) structural recursion emitting two copies per element` |
| **Space Complexity** | `O(2N) duplicated output list` |

## Mathematical & Safety Invariants

- (dupEach xs).length = 2 * xs.length and dupEach (xs ++ ys) = dupEach xs ++ dupEach ys.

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
