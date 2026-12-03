abstract type AbstractAlgorithm_SplaySeq end

struct Engine_SplaySeq <: AbstractAlgorithm_SplaySeq
    checked::Bool
end

Engine_SplaySeq() = Engine_SplaySeq(true)
algorithm_slug(::Engine_SplaySeq) = :splay_tree_ordered_set_jl_d65
