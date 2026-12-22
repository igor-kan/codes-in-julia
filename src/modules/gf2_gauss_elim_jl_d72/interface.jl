abstract type AbstractAlgorithm_Gf2Gauss end

struct Engine_Gf2Gauss <: AbstractAlgorithm_Gf2Gauss
    checked::Bool
end

Engine_Gf2Gauss() = Engine_Gf2Gauss(true)
algorithm_slug(::Engine_Gf2Gauss) = :gf2_gauss_elim_jl_d72
