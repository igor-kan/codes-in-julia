# Composite Simpson 1/3 Fourth-Order Definite Quadrature (`simpson_jl_d1224`)

> Category: **Numerical Quadrature** | Language: **Julia 1.10+**

## Overview

Integrates smooth scalar functions over [a, b] achieving exact values on polynomials up to degree 3.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) even-panel parabolic weighting` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- Integrates cubic polynomials exactly to machine epsilon.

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
