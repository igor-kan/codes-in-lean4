# Left Scan Output Length and Initial-Accumulator Membership Law (`list_scanl_length_d63`)

> Category: **Verified Numerical Algorithms** | Language: **Lean 4.16**

## Overview

Defines a left scan that emits the initial accumulator followed by every running fold value and proves its output is exactly one element longer than the input while retaining the initial accumulator.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) induction over the input stream with a running accumulator` |
| **Space Complexity** | `O(N) output list of prefix accumulations` |

## Mathematical & Safety Invariants

- (scanlN f init xs).length = xs.length + 1 and init ∈ scanlN f init xs for every f, init, and xs.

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
