# Doolittle LU Factorization and Triangular Solve (`doolittle_lu_jl_d71`)

> Category: **Numerical Linear Algebra** | Language: **Julia 1.10+**

## Overview

Computes the Doolittle LU factorization of a square matrix by unit-lower-triangular elimination and solves systems through forward and backward triangular substitution.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^3) factorization plus O(N^2) forward and back substitution` |
| **Space Complexity** | `O(N^2) L and U factors` |

## Mathematical & Safety Invariants

- The product L * U reconstructs the original matrix and solves satisfy A * x = b.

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
