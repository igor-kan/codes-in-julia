# Bulirsch-Stoer Extrapolated ODE Integrator (`bulirsch_stoer_ode_jl_d66`)

> Category: **Differential Equations** | Language: **Julia 1.10+**

## Overview

Integrates scalar initial-value problems with the Bulirsch-Stoer extrapolation scheme, combining modified-midpoint substeps over a geometric sequence of step counts and eliminating leading error terms with Neville extrapolation.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(levels^2 * N) modified-midpoint trials plus Neville extrapolation per macro step` |
| **Space Complexity** | `O(levels^2) extrapolation table per step` |

## Mathematical & Safety Invariants

- The extrapolated estimate matches analytic solutions of linear initial-value problems within the requested tolerance.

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
