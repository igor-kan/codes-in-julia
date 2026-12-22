# Floyd Tortoise and Hare Cycle Analysis (`floyd_cycle_detection_jl_d72`)

> Category: **Pointer Algorithms** | Language: **Julia 1.10+**

## Overview

Detects cycles in a functional successor graph with Brent-free tortoise and hare stepping, then recovers the preperiod length and exact cycle circumference.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(mu + lambda) single-pass cycle detection and O(mu + lambda) entry and length recovery` |
| **Space Complexity** | `O(1) auxiliary pointers` |

## Mathematical & Safety Invariants

- Replaying the predecessor walk from the start reaches the reported cycle entry after exactly mu steps and repeats after lambda steps.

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
