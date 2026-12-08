# Prony Exponential-Sum Parameter Estimator (`prony_exponential_fit_jl_d66`)

> Category: **Signal Processing** | Language: **Julia 1.10+**

## Overview

Recovers the poles and amplitudes of a sum of complex exponentials from uniformly spaced samples by solving a linear prediction system, forming the companion matrix of the predictor, and solving a Vandermonde system for the amplitudes.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N * P^2 + P^3) Hankel least squares plus companion eigenvalue extraction` |
| **Space Complexity** | `O(N * P + P^2) Hankel matrix and Vandermonde storage` |

## Mathematical & Safety Invariants

- Reconstructed samples match the supplied exponential mixture and a single geometric sequence yields its exact ratio and amplitude.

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
