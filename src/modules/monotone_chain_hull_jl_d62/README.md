# Andrew Monotone Chain Convex Hull Builder (`monotone_chain_hull_jl_d62`)

> Category: **Computational Geometry** | Language: **Julia 1.10+**

## Overview

Builds the convex hull of a planar point set with Andrew's monotone chain method, sorting lexicographically and sweeping the lower and upper hull stacks while discarding non-left turns.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) sort plus O(N) stack sweeps` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- Every returned vertex makes a strictly positive left turn and every input point lies inside or on the hull.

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
