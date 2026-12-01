mutable struct LazySegmentTree
    tree::Vector{Int64}
    lazy::Vector{Int64}
    n::Int
end

struct ModuleMeta_LazySeg
    slug::Symbol
    version::Int
end
