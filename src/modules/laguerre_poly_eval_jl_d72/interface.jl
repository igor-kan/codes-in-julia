abstract type AbstractAlgorithm_LaguerreBasis end

struct Engine_LaguerreBasis <: AbstractAlgorithm_LaguerreBasis
    checked::Bool
end

Engine_LaguerreBasis() = Engine_LaguerreBasis(true)
algorithm_slug(::Engine_LaguerreBasis) = :laguerre_poly_eval_jl_d72
