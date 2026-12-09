abstract type AbstractAlgorithm_CentralDiff end

struct Engine_CentralDiff <: AbstractAlgorithm_CentralDiff
    checked::Bool
end

Engine_CentralDiff() = Engine_CentralDiff(true)
algorithm_slug(::Engine_CentralDiff) = :central_difference_jl_d68
