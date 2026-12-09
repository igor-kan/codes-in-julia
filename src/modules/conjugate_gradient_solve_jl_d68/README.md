# Preconditioner-Free Conjugate Gradient Solver (`conjugate_gradient_solve_jl_d68`)

> Category: **Iterative Linear Solvers** | Language: **Julia 1.10+**

## Overview

Solves symmetric positive-definite linear systems with the conjugate gradient method, maintaining mutually conjugate search directions and monotone residual reduction until the tolerance or iteration cap is reached.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(iter * N^2) matrix-vector products for N unknowns` |
| **Space Complexity** | `O(N) residual, direction, and solution vectors` |

## Mathematical & Safety Invariants

- The final residual norm falls below the configured tolerance on well-conditioned systems.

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
