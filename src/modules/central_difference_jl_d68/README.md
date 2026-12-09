# Richardson-Extrapolated Central Difference Derivative (`central_difference_jl_d68`)

> Category: **Numerical Differentiation** | Language: **Julia 1.10+**

## Overview

Estimates first derivatives with symmetric central differences and combines two step sizes through Richardson extrapolation to cancel the leading truncation error.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(1) function evaluations per derivative estimate` |
| **Space Complexity** | `O(1) scalar evaluation state` |

## Mathematical & Safety Invariants

- Linear functions are differentiated exactly and smooth functions match analytic derivatives within tolerance.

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
