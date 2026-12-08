# Sturm Sequence Real-Root Counter on Closed Intervals (`sturm_sequence_roots_jl_d66`)

> Category: **Polynomial Algebra** | Language: **Julia 1.10+**

## Overview

Counts distinct real roots of a polynomial inside an interval by constructing its Sturm chain from successive negated remainders and subtracting the sign-variation counts at the two endpoints.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) Euclid-style chain construction plus O(N) endpoint sign counts` |
| **Space Complexity** | `O(N^2) coefficient storage across the remainder chain` |

## Mathematical & Safety Invariants

- The reported count is zero for a positive constant polynomial and matches known root locations for factored quadratics and cubics.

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
