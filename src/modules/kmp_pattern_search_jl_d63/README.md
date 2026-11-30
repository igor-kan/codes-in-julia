# Knuth-Morris-Pratt Prefix-Function Pattern Matcher (`kmp_pattern_search_jl_d63`)

> Category: **String Algorithms** | Language: **Julia 1.10+**

## Overview

Finds all occurrences of a pattern inside a text in linear time by precomputing the longest proper prefix-suffix table and rewinding the automaton state on mismatches.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N + M) single scan with fallback prefix links` |
| **Space Complexity** | `O(M) prefix function and match list` |

## Mathematical & Safety Invariants

- Reported match offsets are the exact 1-based occurrence positions and the prefix table obeys pi[i] < i for every index.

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
