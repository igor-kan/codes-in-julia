abstract type AbstractAlgorithm_AhoCorasick end

struct Engine_AhoCorasick <: AbstractAlgorithm_AhoCorasick
    checked::Bool
end

Engine_AhoCorasick() = Engine_AhoCorasick(true)
algorithm_slug(::Engine_AhoCorasick) = :aho_corasick_multi_jl_d64
