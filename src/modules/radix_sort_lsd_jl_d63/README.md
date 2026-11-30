# LSD Radix Sort with Configurable Digit Width (`radix_sort_lsd_jl_d63`)

> Category: **Sorting** | Language: **Julia 1.10+**

## Overview

Sorts signed integers with a least-significant-digit radix sort, offsetting negatives into the non-negative domain and running stable counting-sort passes over configurable bit-width digits.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N * P) stable counting passes over P radix digits` |
| **Space Complexity** | `O(N + 2^bits) counting buckets and output buffer` |

## Mathematical & Safety Invariants

- The produced permutation is non-decreasing and equal to the standard library sort for every input.

## Module Architecture

| File | Lifecycle Role |
| :--- | :--- |
| `types.jl` | Stage 01 |
| `errors.jl` | Stage 02 |
| `interface.jl` | Stage 03 |
| `core.jl` | Stage 04 |
| `validation.jl` | Stage 05 |
| `fast_path.jl` | Stage 06 |
| `concurrent.jl` | Stage 07 |
| `invariants.jl` | Stage 08 |
| `unit_tests.jl` | Stage 09 |
| `property_tests.jl` | Stage 10 |
| `benchmark.jl` | Stage 11 |
| `README.md` | Stage 12 |

## Verification & Execution Example

```text
julia -e 'for f in ["types.jl","errors.jl","interface.jl","core.jl","validation.jl","fast_path.jl","concurrent.jl","invariants.jl","unit_tests.jl"]; include(f); end'
```

---
© 2026 Igor Kan
