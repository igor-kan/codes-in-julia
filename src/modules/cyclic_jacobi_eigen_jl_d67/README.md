# Cyclic Jacobi Sweep Symmetric Eigensolver (`cyclic_jacobi_eigen_jl_d67`)

> Category: **Numerical Linear Algebra** | Language: **Julia 1.10+**

## Overview

Diagonalizes a real symmetric matrix with repeated cyclic Jacobi sweeps, applying orthogonal plane rotations that annihilate each selected off-diagonal pair and accumulating the rotations into the eigenvector matrix.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(sweeps * N^3) plane rotations zeroing off-diagonal entries of an N by N matrix` |
| **Space Complexity** | `O(N^2) working matrix and accumulated rotation storage` |

## Mathematical & Safety Invariants

- Eigenvalues sum to the matrix trace and the accumulated eigenvectors are orthogonal to machine precision.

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
