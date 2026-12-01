mutable struct SkipNode
    value::Int64
    next::Vector{Union{Nothing, SkipNode}}
end

mutable struct SkipListSet
    head::SkipNode
    levels::Int
    count::Int
    rng::UInt64
end

struct ModuleMeta_SkipList
    slug::Symbol
    version::Int
end
