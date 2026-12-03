abstract type AbstractAlgorithm_Gmres end

struct Engine_Gmres <: AbstractAlgorithm_Gmres
    checked::Bool
end

Engine_Gmres() = Engine_Gmres(true)
algorithm_slug(::Engine_Gmres) = :gmres_krylov_solver_jl_d65
