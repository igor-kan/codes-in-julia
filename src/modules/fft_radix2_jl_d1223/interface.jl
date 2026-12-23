abstract type AbstractAlgorithm_FftRadix2 end

struct Engine_FftRadix2 <: AbstractAlgorithm_FftRadix2
    checked::Bool
end

Engine_FftRadix2() = Engine_FftRadix2(true)
algorithm_slug(::Engine_FftRadix2) = :fft_radix2_jl_d1223
