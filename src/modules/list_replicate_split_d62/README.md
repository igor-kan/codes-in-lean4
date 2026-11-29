# Uniform Replication Length Law and Additive Decomposition (`list_replicate_split_d62`)

> Category: **Verified Data Structures** | Language: **Lean 4.16**

## Overview

Builds uniform repetitions of a natural value and proves both that the produced length equals the counter and that iteration counts split additively across list concatenation.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) structural recursion over the replication counter` |
| **Space Complexity** | `O(N) generated list` |

## Mathematical & Safety Invariants

- (repN n x).length = n and repN (m + n) x = repN m x ++ repN n x.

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
