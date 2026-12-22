# Kahn Topological Order with Cycle Detection (`kahn_toposort_dag_jl_d72`)

> Category: **Graph Algorithms** | Language: **Julia 1.10+**

## Overview

Produces a topological ordering of a directed graph by repeatedly removing zero-indegree vertices, and reports an acyclic flag when vertices remain blocked by a directed cycle.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(V + E) indegree peeling over adjacency lists` |
| **Space Complexity** | `O(V + E)` |

## Mathematical & Safety Invariants

- Every edge points forward in the returned order exactly when the graph is acyclic.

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
