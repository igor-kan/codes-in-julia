# Union-Find with Path Compression & Union by Rank (`union_find_rank_jl_d62`)

> Category: **Disjoint Sets** | Language: **Julia 1.10+**

## Overview

Maintains disjoint sets over integer labels with iterative path compression and union by rank, tracking the number of remaining connected components after each merge.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(alpha(N)) amortized find and union` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- A union decreases the component count exactly when it merges two distinct roots, and all elements of a merged set share one root.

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
