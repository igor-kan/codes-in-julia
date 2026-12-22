# Laguerre Polynomial Three-Term Recurrence (`laguerre_poly_eval_jl_d72`)

> Category: **Orthogonal Polynomials** | Language: **Julia 1.10+**

## Overview

Evaluates unweighted Laguerre polynomials L_n(x) using the stable three-term recurrence and sums finite Laguerre expansions with caller supplied coefficients.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) two-register recurrence for one basis value and O(N) series accumulation` |
| **Space Complexity** | `O(1) auxiliary state` |

## Mathematical & Safety Invariants

- At the origin every Laguerre basis polynomial equals one.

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
