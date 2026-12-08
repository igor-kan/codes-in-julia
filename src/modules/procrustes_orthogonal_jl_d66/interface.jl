abstract type AbstractAlgorithm_Procrustes end

struct Engine_Procrustes <: AbstractAlgorithm_Procrustes
    checked::Bool
end

Engine_Procrustes() = Engine_Procrustes(true)
algorithm_slug(::Engine_Procrustes) = :procrustes_orthogonal_jl_d66
