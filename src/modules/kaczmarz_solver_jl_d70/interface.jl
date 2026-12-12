abstract type AbstractAlgorithm_Kaczmarz end

struct Engine_Kaczmarz <: AbstractAlgorithm_Kaczmarz
    checked::Bool
end

Engine_Kaczmarz() = Engine_Kaczmarz(true)
algorithm_slug(::Engine_Kaczmarz) = :kaczmarz_solver_jl_d70
