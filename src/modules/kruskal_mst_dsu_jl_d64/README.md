# Kruskal Minimum Spanning Forest with Union-Find (`kruskal_mst_dsu_jl_d64`)

> Category: **Graph Algorithms** | Language: **Julia 1.10+**

## Overview

Builds a minimum spanning forest of an undirected weighted graph by sorting edges and greedily merging components with a path-halving union-find structure until no further edge joins distinct components.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(E log E) edge sort plus near-constant union-find merges` |
| **Space Complexity** | `O(V + E) edge list and disjoint-set arrays` |

## Mathematical & Safety Invariants

- Chosen edges form an acyclic forest whose total weight is minimal for every connected component.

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
