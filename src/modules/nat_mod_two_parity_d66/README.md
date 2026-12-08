# Modulo-Two Parity Dichotomy and Even-Odd Construction Laws (`nat_mod_two_parity_d66`)

> Category: **Verified Number Theory** | Language: **Lean 4.16**

## Overview

Formalizes modulo-two parity and proves every natural number reduces to zero or one, that doubling any natural number is even, and that one plus a double is odd.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(1) constant-time remainder evaluation per natural number` |
| **Space Complexity** | `O(1) symbolic state` |

## Mathematical & Safety Invariants

- n % 2 = 0 or n % 2 = 1, (2 * n) % 2 = 0, and (2 * n + 1) % 2 = 1.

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
