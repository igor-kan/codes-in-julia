# Hierholzer Stack-Based Eulerian Circuit Finder (`hierholzer_euler_circuit_jl_d65`)

> Category: **Graph Algorithms** | Language: **Julia 1.10+**

## Overview

Finds an Eulerian circuit in a directed graph with balanced in- and out-degrees by threading unused arcs through a stack and splicing completed sub-circuits back into the final tour.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(V + E) edge-pointer traversal with stack splicing` |
| **Space Complexity** | `O(V + E) adjacency, degree, and stack storage` |

## Mathematical & Safety Invariants

- A reported circuit uses every edge exactly once and consecutive vertices are connected by a supplied arc.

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
