# Natural Cubic Spline Interpolant (`natural_cubic_spline_jl_d69`)

> Category: **Interpolation** | Language: **Julia 1.10+**

## Overview

Builds the natural cubic spline through strictly increasing knots by solving a tridiagonal system for the nodal second derivatives and evaluates the piecewise cubic with the standard Hermite blending form.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) tridiagonal solve plus O(log N) point evaluation` |
| **Space Complexity** | `O(N) knot, value, and second-derivative storage` |

## Mathematical & Safety Invariants

- The spline reproduces every knot value and is exact on affine data.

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
