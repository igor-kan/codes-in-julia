# Doolittle LU Factorization with Partial Pivoting (`doolittle_lu_solve_jl_d68`)

> Category: **Numerical Linear Algebra** | Language: **Julia 1.10+**

## Overview

Factors a dense square matrix into unit-lower and upper triangular factors with row pivoting for stability, then solves linear systems by forward and backward substitution through the recorded permutation.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^3) elimination plus O(N^2) forward and backward substitution` |
| **Space Complexity** | `O(N^2) packed LU factors plus a permutation vector` |

## Mathematical & Safety Invariants

- Reconstructing the permuted matrix from the LU factors matches the original input.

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
