abstract type AbstractAlgorithm_Romberg end

struct Engine_Romberg <: AbstractAlgorithm_Romberg
    checked::Bool
end

Engine_Romberg() = Engine_Romberg(true)
algorithm_slug(::Engine_Romberg) = :romberg_integration_jl_d68
