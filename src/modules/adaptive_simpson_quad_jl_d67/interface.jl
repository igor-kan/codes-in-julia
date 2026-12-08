abstract type AbstractAlgorithm_AdaptiveSimpson end

struct Engine_AdaptiveSimpson <: AbstractAlgorithm_AdaptiveSimpson
    checked::Bool
end

Engine_AdaptiveSimpson() = Engine_AdaptiveSimpson(true)
algorithm_slug(::Engine_AdaptiveSimpson) = :adaptive_simpson_quad_jl_d67
