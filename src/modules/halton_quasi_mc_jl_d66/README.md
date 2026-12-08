# Halton Low-Discrepancy Quasi-Monte Carlo Integrator (`halton_quasi_mc_jl_d66`)

> Category: **Randomized Quadrature** | Language: **Julia 1.10+**

## Overview

Approximates multidimensional integrals with a deterministic Halton sequence, mapping each sample index through radical inverses in distinct prime bases so the points fill the unit cube more evenly than pseudo-random draws.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N * D * log N) radical-inverse sample generation over N points in D dimensions` |
| **Space Complexity** | `O(D) prime bases and one point at a time` |

## Mathematical & Safety Invariants

- Every generated coordinate lies in [0, 1) and the estimator reproduces the exact integral of separable polynomial integrands within the sampling error budget.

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
