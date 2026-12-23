mutable struct RadixHeapD73
    buckets::Vector{Vector{Tuple{Int, Int}}}
    last::Int
    count::Int
end

struct ModuleMeta_RadixHeap
    slug::Symbol
    version::Int
end
