# Neville Iterated Polynomial Interpolation (`neville_interpolation_jl_d70`)

> Category: **Interpolation** | Language: **Julia 1.10+**

## Overview

Evaluates the unique interpolating polynomial through distinct nodes at a target point by repeatedly combining adjacent tableau entries with linear weights, avoiding an explicit coefficient solve.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) in-place triangular interpolation tableau` |
| **Space Complexity** | `O(N) working value vector` |

## Mathematical & Safety Invariants

- Polynomials of degree <= N-1 are reproduced exactly and the tableau stores no coefficients.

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
