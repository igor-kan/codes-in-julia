abstract type AbstractAlgorithm_FftD69 end

struct Engine_FftD69 <: AbstractAlgorithm_FftD69
    checked::Bool
end

Engine_FftD69() = Engine_FftD69(true)
algorithm_slug(::Engine_FftD69) = :radix2_fft_jl_d69
