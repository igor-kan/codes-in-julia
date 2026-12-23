# Fraction-Free Bareiss Determinant Elimination (`bareiss_det_exact_jl_d73`)

> Category: **Numerical Linear Algebra** | Language: **Julia 1.10+**

## Overview

Computes a matrix determinant with Bareiss fraction-free elimination, tracking row-swap sign and short-circuiting to zero when no nonzero pivot remains in a column.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^3) fraction-free Gaussian elimination with exact division` |
| **Space Complexity** | `O(N^2) working matrix` |

## Mathematical & Safety Invariants

- Determinants of integer-valued matrices agree with exact Leibniz results and row swaps flip the sign.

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
