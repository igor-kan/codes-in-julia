# Dormand-Prince RK45 Adaptive ODE Integrator (`dormand_prince_rk45_jl_d67`)

> Category: **Differential Equations** | Language: **Julia 1.10+**

## Overview

Integrates scalar initial-value problems with the Dormand-Prince fifth-order embedded fourth-order pair, accepting each step only when the local error estimate stays under the tolerance and otherwise halving the proposed step.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(1) seven-stage embedded Runge-Kutta pair per accepted or rejected step` |
| **Space Complexity** | `O(1) stage storage with adaptive step control` |

## Mathematical & Safety Invariants

- The step error estimate drives the step size so linear and exponential test problems match their analytic solutions within tolerance.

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
