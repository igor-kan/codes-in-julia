# Moving Least-Squares Local Linear Smoother (`moving_least_squares_jl_d70`)

> Category: **Scattered Data Approximation** | Language: **Julia 1.10+**

## Overview

Reconstructs a smooth value at a query point by fitting a weighted affine model to its neighbourhood with Gaussian kernel weights, which reproduces affine data exactly and decays distant samples.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(M) Gaussian-weighted local moments per query point` |
| **Space Complexity** | `O(M) input samples and O(1) accumulator state` |

## Mathematical & Safety Invariants

- Affine sample fields are reproduced exactly and constant fields return the constant everywhere.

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
