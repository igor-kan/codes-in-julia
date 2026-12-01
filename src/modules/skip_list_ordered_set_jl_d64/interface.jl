abstract type AbstractAlgorithm_SkipList end

struct Engine_SkipList <: AbstractAlgorithm_SkipList
    checked::Bool
end

Engine_SkipList() = Engine_SkipList(true)
algorithm_slug(::Engine_SkipList) = :skip_list_ordered_set_jl_d64
