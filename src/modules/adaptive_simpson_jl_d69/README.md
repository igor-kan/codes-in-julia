# Adaptive Simpson Quadrature (`adaptive_simpson_jl_d69`)

> Category: **Numerical Integration** | Language: **Julia 1.10+**

## Overview

Integrates a smooth function by recursively halving panels and comparing the composite Simpson estimate with its two-child refinement, accepting panels whose Richardson-corrected error meets a split tolerance.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(2^depth) recursive panel refinements driven by a local error test` |
| **Space Complexity** | `O(depth) recursion stack` |

## Mathematical & Safety Invariants

- Quintic polynomials integrate exactly and smooth trig integrands match analytic values.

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
