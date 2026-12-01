struct WeightedEdge
    u::Int
    v::Int
    w::Int64
end

mutable struct DisjointSet
    parent::Vector{Int}
    rank::Vector{Int}
end

struct ModuleMeta_Kruskal
    slug::Symbol
    version::Int
end
