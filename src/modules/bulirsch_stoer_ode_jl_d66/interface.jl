abstract type AbstractAlgorithm_BulirschStoer end

struct Engine_BulirschStoer <: AbstractAlgorithm_BulirschStoer
    checked::Bool
end

Engine_BulirschStoer() = Engine_BulirschStoer(true)
algorithm_slug(::Engine_BulirschStoer) = :bulirsch_stoer_ode_jl_d66
