abstract type AbstractAlgorithm_BooleRule end

struct Engine_BooleRule <: AbstractAlgorithm_BooleRule
    checked::Bool
end

Engine_BooleRule() = Engine_BooleRule(true)
algorithm_slug(::Engine_BooleRule) = :boole_composite_quad_jl_d72
