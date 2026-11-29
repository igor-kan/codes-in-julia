mutable struct UnionFind
    parent::Vector{Int}
    rank::Vector{Int}
    components::Int
end

struct ModuleMeta_UnionFind
    slug::Symbol
    version::Int
end
