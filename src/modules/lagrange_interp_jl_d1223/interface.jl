abstract type AbstractAlgorithm_BaryLag end

struct Engine_BaryLag <: AbstractAlgorithm_BaryLag
    checked::Bool
end

Engine_BaryLag() = Engine_BaryLag(true)
algorithm_slug(::Engine_BaryLag) = :lagrange_interp_jl_d1223
