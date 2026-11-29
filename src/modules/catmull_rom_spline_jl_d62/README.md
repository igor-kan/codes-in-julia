# Catmull-Rom Cubic Spline Interpolating Sampler (`catmull_rom_spline_jl_d62`)

> Category: **Interpolation** | Language: **Julia 1.10+**

## Overview

Interpolates a sequence of control points with Catmull-Rom cubic segments, generating smooth curves that pass through every input point using neighbouring points to build tangent vectors.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N * S) cubic Hermite segment evaluation` |
| **Space Complexity** | `O(N * S)` |

## Mathematical & Safety Invariants

- Sampled curve starts at the first control point, ends at the last, and a collinear control polygon produces a straight line.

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
