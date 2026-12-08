# Recursive Adaptive Simpson Quadrature (`adaptive_simpson_quad_jl_d67`)

> Category: **Adaptive Quadrature** | Language: **Julia 1.10+**

## Overview

Estimates a definite integral by recursively subdividing intervals and comparing each two-panel Simpson sum against its single-panel parent, accepting a Richardson-corrected value once the discrepancy falls below a scaled tolerance.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(evaluations) recursive halving until the local Simpson error estimate is met` |
| **Space Complexity** | `O(depth) recursion stack` |

## Mathematical & Safety Invariants

- Linear integrands are integrated exactly and smooth analytic integrals match their closed forms within tolerance.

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
