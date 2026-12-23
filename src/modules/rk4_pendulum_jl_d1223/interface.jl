abstract type AbstractAlgorithm_RkPend end

struct Engine_RkPend <: AbstractAlgorithm_RkPend
    checked::Bool
end

Engine_RkPend() = Engine_RkPend(true)
algorithm_slug(::Engine_RkPend) = :rk4_pendulum_jl_d1223
