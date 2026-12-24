abstract type AbstractAlgorithm_Chol24 end

struct Engine_Chol24 <: AbstractAlgorithm_Chol24
    checked::Bool
end

Engine_Chol24() = Engine_Chol24(true)
algorithm_slug(::Engine_Chol24) = :cholesky_jl_d1224
