abstract type AbstractAlgorithm_Neville end

struct Engine_Neville <: AbstractAlgorithm_Neville
    checked::Bool
end

Engine_Neville() = Engine_Neville(true)
algorithm_slug(::Engine_Neville) = :neville_interpolation_jl_d70
