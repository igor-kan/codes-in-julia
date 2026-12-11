abstract type AbstractAlgorithm_BrentRoot end

struct Engine_BrentRoot <: AbstractAlgorithm_BrentRoot
    checked::Bool
end

Engine_BrentRoot() = Engine_BrentRoot(true)
algorithm_slug(::Engine_BrentRoot) = :brent_root_jl_d69
