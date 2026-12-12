abstract type AbstractAlgorithm_MlsFit end

struct Engine_MlsFit <: AbstractAlgorithm_MlsFit
    checked::Bool
end

Engine_MlsFit() = Engine_MlsFit(true)
algorithm_slug(::Engine_MlsFit) = :moving_least_squares_jl_d70
