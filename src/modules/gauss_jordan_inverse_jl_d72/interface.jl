abstract type AbstractAlgorithm_GaussJordanInv end

struct Engine_GaussJordanInv <: AbstractAlgorithm_GaussJordanInv
    checked::Bool
end

Engine_GaussJordanInv() = Engine_GaussJordanInv(true)
algorithm_slug(::Engine_GaussJordanInv) = :gauss_jordan_inverse_jl_d72
