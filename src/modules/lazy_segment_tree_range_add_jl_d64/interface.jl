abstract type AbstractAlgorithm_LazySeg end

struct Engine_LazySeg <: AbstractAlgorithm_LazySeg
    checked::Bool
end

Engine_LazySeg() = Engine_LazySeg(true)
algorithm_slug(::Engine_LazySeg) = :lazy_segment_tree_range_add_jl_d64
