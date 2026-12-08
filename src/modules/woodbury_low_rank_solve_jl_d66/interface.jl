abstract type AbstractAlgorithm_Woodbury end

struct Engine_Woodbury <: AbstractAlgorithm_Woodbury
    checked::Bool
end

Engine_Woodbury() = Engine_Woodbury(true)
algorithm_slug(::Engine_Woodbury) = :woodbury_low_rank_solve_jl_d66
