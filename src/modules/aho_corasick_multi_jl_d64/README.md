# Aho-Corasick Multi-Pattern Dictionary Matcher (`aho_corasick_multi_jl_d64`)

> Category: **String Algorithms** | Language: **Julia 1.10+**

## Overview

Builds an automaton over a dictionary of patterns with failure links and inherited output sets so that one left-to-right pass over a text reports every pattern occurrence ending at each position.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N + total pattern length + matches) automaton scan` |
| **Space Complexity** | `O(total pattern length * alphabet) transition storage` |

## Mathematical & Safety Invariants

- Every reported match is a genuine occurrence in the text and every genuine occurrence is reported exactly once.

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
