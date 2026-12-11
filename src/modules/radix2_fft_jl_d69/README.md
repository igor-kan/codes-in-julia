# Radix-2 Cooley-Tukey Fast Fourier Transform (`radix2_fft_jl_d69`)

> Category: **Signal Processing** | Language: **Julia 1.10+**

## Overview

Computes the discrete Fourier transform of a real signal by zero-padding to a power of two, applying bit-reversal permutation, and running iterative radix-2 butterfly stages with twiddle factors.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(M log M) butterflies over the next power-of-two length M` |
| **Space Complexity** | `O(M) real and imaginary work arrays` |

## Mathematical & Safety Invariants

- A constant signal concentrates all energy in the DC bin and Parseval energy is preserved.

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
