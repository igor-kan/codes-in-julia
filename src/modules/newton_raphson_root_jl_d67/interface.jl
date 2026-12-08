abstract type AbstractAlgorithm_NewtonRaphson end

struct Engine_NewtonRaphson <: AbstractAlgorithm_NewtonRaphson
    checked::Bool
end

Engine_NewtonRaphson() = Engine_NewtonRaphson(true)
algorithm_slug(::Engine_NewtonRaphson) = :newton_raphson_root_jl_d67
