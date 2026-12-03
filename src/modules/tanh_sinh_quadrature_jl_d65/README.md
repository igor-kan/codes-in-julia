# Double-Exponential Tanh-Sinh Quadrature for Finite Intervals (`tanh_sinh_quadrature_jl_d65`)

> Category: **Adaptive Quadrature** | Language: **Julia 1.10+**

## Overview

Integrates smooth and endpoint-singular functions over finite intervals by transforming the trapezoidal rule with the double-exponential map x = tanh(pi/2 sinh t), clustering nodes near both endpoints.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K) trapezoidal doubling-exponential sample summation over K nodes` |
| **Space Complexity** | `O(1) auxiliary state for a fixed rule` |

## Mathematical & Safety Invariants

- Constants, polynomials, and exponentials integrate to their analytic values within the configured tolerance.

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
