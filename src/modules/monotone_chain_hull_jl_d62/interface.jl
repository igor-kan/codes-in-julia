abstract type AbstractAlgorithm_Hull end

struct Engine_Hull <: AbstractAlgorithm_Hull
    checked::Bool
end

Engine_Hull() = Engine_Hull(true)
algorithm_slug(::Engine_Hull) = :monotone_chain_hull_jl_d62
