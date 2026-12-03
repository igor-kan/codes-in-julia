# Restarted GMRES Krylov Linear Solver with Givens Rotations (`gmres_krylov_solver_jl_d65`)

> Category: **Krylov Subspace Methods** | Language: **Julia 1.10+**

## Overview

Solves nonsymmetric dense linear systems with the generalized minimal residual method, building an Arnoldi basis, applying Givens rotations to the Hessenberg matrix, and extracting the least-squares solution without forming normal equations.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K * N^2) Arnoldi basis construction with K GMRES iterations` |
| **Space Complexity** | `O(N * K) basis and Hessenberg storage` |

## Mathematical & Safety Invariants

- The reported residual norm equals the true residual and a zero right-hand side requires no iterations.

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
