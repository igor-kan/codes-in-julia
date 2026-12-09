abstract type AbstractAlgorithm_DoolittleLU end

struct Engine_DoolittleLU <: AbstractAlgorithm_DoolittleLU
    checked::Bool
end

Engine_DoolittleLU() = Engine_DoolittleLU(true)
algorithm_slug(::Engine_DoolittleLU) = :doolittle_lu_solve_jl_d68
