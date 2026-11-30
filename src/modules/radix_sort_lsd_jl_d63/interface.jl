abstract type AbstractAlgorithm_Radix end

struct Engine_Radix <: AbstractAlgorithm_Radix
    checked::Bool
end

Engine_Radix() = Engine_Radix(true)
algorithm_slug(::Engine_Radix) = :radix_sort_lsd_jl_d63
