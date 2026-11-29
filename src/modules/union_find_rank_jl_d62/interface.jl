abstract type AbstractAlgorithm_UnionFind end

struct Engine_UnionFind <: AbstractAlgorithm_UnionFind
    checked::Bool
end

Engine_UnionFind() = Engine_UnionFind(true)
algorithm_slug(::Engine_UnionFind) = :union_find_rank_jl_d62
