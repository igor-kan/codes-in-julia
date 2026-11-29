# A-Star Manhattan Heuristic Grid Pathfinder (`a_star_grid_search_jl_d62`)

> Category: **Pathfinding** | Language: **Julia 1.10+**

## Overview

Finds a shortest four-neighbour path across a boolean obstacle grid using A* search with the Manhattan distance as an admissible and consistent heuristic.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(V log V) best-first frontier expansion with Manhattan estimate` |
| **Space Complexity** | `O(V) distance and predecessor matrices` |

## Mathematical & Safety Invariants

- Returned path is contiguous, avoids blocked cells, and its step count equals the reported distance.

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
