abstract type AbstractAlgorithm_DivDiff end

struct Engine_DivDiff <: AbstractAlgorithm_DivDiff
    checked::Bool
end

Engine_DivDiff() = Engine_DivDiff(true)
algorithm_slug(::Engine_DivDiff) = :newton_divided_difference_jl_d68
