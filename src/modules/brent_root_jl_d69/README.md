# Brent Bracketing Root Solver (`brent_root_jl_d69`)

> Category: **Root Finding** | Language: **Julia 1.10+**

## Overview

Locates a scalar root inside a sign-changing bracket by combining secant and inverse quadratic interpolation with bisection safeguards that keep every iterate inside the current bracket.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(max_iter) safeguarded secant and inverse-quadratic steps` |
| **Space Complexity** | `O(1) four-point bracketing state` |

## Mathematical & Safety Invariants

- The returned root leaves a residual below tolerance and remains inside the supplied bracket.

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
