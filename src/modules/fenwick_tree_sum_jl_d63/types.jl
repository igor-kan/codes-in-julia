mutable struct FenwickTree
    tree::Vector{Int64}
    size::Int
end

struct ModuleMeta_Fenwick
    slug::Symbol
    version::Int
end
