abstract type AbstractAlgorithm_DormandPrince end

struct Engine_DormandPrince <: AbstractAlgorithm_DormandPrince
    checked::Bool
end

Engine_DormandPrince() = Engine_DormandPrince(true)
algorithm_slug(::Engine_DormandPrince) = :dormand_prince_rk45_jl_d67
