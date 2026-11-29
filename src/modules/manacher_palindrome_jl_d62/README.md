# Manacher Linear-Time Longest Palindrome Scanner (`manacher_palindrome_jl_d62`)

> Category: **String Algorithms** | Language: **Julia 1.10+**

## Overview

Finds the longest palindromic substring in linear time by transforming the text with separators and reusing mirrored radii so each character is matched at most once.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) centre expansion with mirror reuse` |
| **Space Complexity** | `O(N) transformed buffer plus radii` |

## Mathematical & Safety Invariants

- Reported maximum palindrome length never exceeds the text length and matches brute-force scanning on short inputs.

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
