abstract type AbstractAlgorithm_Rkf45 end

struct Engine_Rkf45 <: AbstractAlgorithm_Rkf45
    checked::Bool
end

Engine_Rkf45() = Engine_Rkf45(true)
algorithm_slug(::Engine_Rkf45) = :rkf45_ode_jl_d69
