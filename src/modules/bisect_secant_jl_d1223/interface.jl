abstract type AbstractAlgorithm_HybRoot end

struct Engine_HybRoot <: AbstractAlgorithm_HybRoot
    checked::Bool
end

Engine_HybRoot() = Engine_HybRoot(true)
algorithm_slug(::Engine_HybRoot) = :bisect_secant_jl_d1223
