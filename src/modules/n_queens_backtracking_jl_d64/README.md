# N-Queens Backtracking Solution Enumerator (`n_queens_backtracking_jl_d64`)

> Category: **Backtracking** | Language: **Julia 1.10+**

## Overview

Enumerates placements of N non-attacking queens on an N by N board using either a bitmask board solver for counting or an explicit column vector for reconstruction, pruning any column or diagonal conflict on the fly.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N!) worst-case search with bitmask column and diagonal pruning` |
| **Space Complexity** | `O(N) recursion stack plus solution buffers` |

## Mathematical & Safety Invariants

- Every returned placement has exactly N columns, no shared rows, and no shared diagonals, and the counted total matches the enumerated total.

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
