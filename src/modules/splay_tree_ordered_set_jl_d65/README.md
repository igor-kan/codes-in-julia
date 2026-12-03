# Self-Adjusting Splay Tree Ordered Integer Set (`splay_tree_ordered_set_jl_d65`)

> Category: **Data Structures** | Language: **Julia 1.10+**

## Overview

Maintains an ordered set of 64-bit integers as a binary search tree that promotes freshly inserted keys to the root through zig rotations, keeping recently touched elements near the top of the tree.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(log N) amortized search and insertion via root-splaying rotations` |
| **Space Complexity** | `O(N) node storage with two child pointers per node` |

## Mathematical & Safety Invariants

- In-order traversal is strictly increasing and duplicate insertion never changes the reported element count.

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
