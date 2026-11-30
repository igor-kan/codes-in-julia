abstract type AbstractAlgorithm_Fenwick end

struct Engine_Fenwick <: AbstractAlgorithm_Fenwick
    checked::Bool
end

Engine_Fenwick() = Engine_Fenwick(true)
algorithm_slug(::Engine_Fenwick) = :fenwick_tree_sum_jl_d63
