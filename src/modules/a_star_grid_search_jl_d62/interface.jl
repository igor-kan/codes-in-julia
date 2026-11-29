abstract type AbstractAlgorithm_AStar end

struct Engine_AStar <: AbstractAlgorithm_AStar
    checked::Bool
end

Engine_AStar() = Engine_AStar(true)
algorithm_slug(::Engine_AStar) = :a_star_grid_search_jl_d62
