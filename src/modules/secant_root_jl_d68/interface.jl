abstract type AbstractAlgorithm_SecantRoot end

struct Engine_SecantRoot <: AbstractAlgorithm_SecantRoot
    checked::Bool
end

Engine_SecantRoot() = Engine_SecantRoot(true)
algorithm_slug(::Engine_SecantRoot) = :secant_root_jl_d68
