# Deterministic Median-of-Medians Order Statistic Selector (`median_of_medians_jl_d63`)

> Category: **Selection** | Language: **Julia 1.10+**

## Overview

Selects the k-th smallest element in guaranteed linear time by grouping the range into fives, recursively selecting the median of group medians as pivot, and three-way partitioning around it.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) worst-case selection via median-of-medians pivot` |
| **Space Complexity** | `O(N) working copy plus O(log N) recursion` |

## Mathematical & Safety Invariants

- The selected value equals the sorted array entry at rank k for every k and duplicate-heavy inputs are handled by three-way partitioning.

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
