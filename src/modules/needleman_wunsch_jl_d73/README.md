# Needleman-Wunsch Global Sequence Alignment (`needleman_wunsch_jl_d73`)

> Category: **Bioinformatics** | Language: **Julia 1.10+**

## Overview

Computes optimal global alignment score between two symbol strings using linear gap penalties and deterministic traceback that prefers diagonal matches over gaps.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(M * N) dynamic programming over all prefix pairs` |
| **Space Complexity** | `O(M * N) score and traceback tables` |

## Mathematical & Safety Invariants

- Aligning a string with itself attains the match-only score and empty-input alignments reduce to pure gaps.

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
