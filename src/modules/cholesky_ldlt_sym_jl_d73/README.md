# Symmetric LDLT Factorization with Unit Lower Factor (`cholesky_ldlt_sym_jl_d73`)

> Category: **Numerical Linear Algebra** | Language: **Julia 1.10+**

## Overview

Factorizes a symmetric positive-definite matrix as A = L * D * L^T with unit lower triangular L and positive diagonal D, then solves linear systems by forward, diagonal, and backward substitution.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^3) symmetric elimination with one diagonal pivot per column` |
| **Space Complexity** | `O(N^2) lower and diagonal storage` |

## Mathematical & Safety Invariants

- Reconstructing L * Diagonal(D) * L' matches the source matrix to machine precision.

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
