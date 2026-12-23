abstract type AbstractAlgorithm_RadixHeap end

struct Engine_RadixHeap <: AbstractAlgorithm_RadixHeap
    checked::Bool
end

Engine_RadixHeap() = Engine_RadixHeap(true)
algorithm_slug(::Engine_RadixHeap) = :radix_heap_monotone_jl_d73
