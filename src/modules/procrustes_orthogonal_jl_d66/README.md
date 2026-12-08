# Orthogonal Procrustes Rotation Fit via Singular Value Decomposition (`procrustes_orthogonal_jl_d66`)

> Category: **Numerical Linear Algebra** | Language: **Julia 1.10+**

## Overview

Finds the orthogonal matrix that best maps one point configuration onto another in the least-squares Frobenius sense, solving the orthogonal Procrustes problem through the singular value decomposition of the cross-covariance matrix.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(M * N^2 + N^3) cross-covariance product plus thin SVD` |
| **Space Complexity** | `O(M * N + N^2) cross-covariance and rotation storage` |

## Mathematical & Safety Invariants

- The returned matrix is orthogonal and recovers the exact generator rotation when the target is a rotated copy of the source.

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
