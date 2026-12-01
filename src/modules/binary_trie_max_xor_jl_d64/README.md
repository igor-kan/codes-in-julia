# Bitwise Binary Trie for Maximum XOR Pair Search (`binary_trie_max_xor_jl_d64`)

> Category: **Bit Manipulation** | Language: **Julia 1.10+**

## Overview

Stores integers in a binary trie keyed by their bit representation and answers maximum-XOR queries by walking the opposite bit branch whenever it exists, enabling streaming maximum pair discovery.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(B) per insertion and O(B) per maximum-XOR query over B bits` |
| **Space Complexity** | `O(N * B) trie nodes` |

## Mathematical & Safety Invariants

- A maximum-XOR query returns the exact best value among inserted keys and repeated insertion of one key never changes the answer.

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
