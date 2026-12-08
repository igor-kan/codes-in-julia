abstract type AbstractAlgorithm_BisectionRoot end

struct Engine_BisectionRoot <: AbstractAlgorithm_BisectionRoot
    checked::Bool
end

Engine_BisectionRoot() = Engine_BisectionRoot(true)
algorithm_slug(::Engine_BisectionRoot) = :bisection_root_jl_d67
