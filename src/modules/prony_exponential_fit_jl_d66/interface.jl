abstract type AbstractAlgorithm_Prony end

struct Engine_Prony <: AbstractAlgorithm_Prony
    checked::Bool
end

Engine_Prony() = Engine_Prony(true)
algorithm_slug(::Engine_Prony) = :prony_exponential_fit_jl_d66
