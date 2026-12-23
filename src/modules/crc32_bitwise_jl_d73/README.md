# Bitwise Reflected CRC-32 IEEE 802.3 Checksum (`crc32_bitwise_jl_d73`)

> Category: **Checksums** | Language: **Julia 1.10+**

## Overview

Computes the standard reflected CRC-32 checksum over a byte vector using the IEEE reversed polynomial with initial and final exclusive-or masks.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(8 * N) bit-at-a-time polynomial division` |
| **Space Complexity** | `O(1) auxiliary state` |

## Mathematical & Safety Invariants

- The standard check value over ASCII 123456789 is 0xCBF43926 and empty input hashes to zero.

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
