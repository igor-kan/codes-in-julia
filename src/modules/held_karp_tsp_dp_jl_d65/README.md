# Held-Karp Bitmask Dynamic Programming Traveling Salesman (`held_karp_tsp_dp_jl_d65`)

> Category: **Dynamic Programming** | Language: **Julia 1.10+**

## Overview

Computes an optimal Hamiltonian tour through a symmetric distance matrix with the Held-Karp subset dynamic program, then rebuilds the visiting order from stored predecessor pointers.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(2^N * N^2) subset-state relaxation over N cities` |
| **Space Complexity** | `O(2^N * N) distance and predecessor tables` |

## Mathematical & Safety Invariants

- The reported tour cost equals the sum of consecutive distances including the return leg and the reconstructed path is a permutation of all cities.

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
