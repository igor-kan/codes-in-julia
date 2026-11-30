abstract type AbstractAlgorithm_MedianOfMedians end

struct Engine_MedianOfMedians <: AbstractAlgorithm_MedianOfMedians
    checked::Bool
end

Engine_MedianOfMedians() = Engine_MedianOfMedians(true)
algorithm_slug(::Engine_MedianOfMedians) = :median_of_medians_jl_d63
