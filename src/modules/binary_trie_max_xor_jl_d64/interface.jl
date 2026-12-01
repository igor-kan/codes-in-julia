abstract type AbstractAlgorithm_BitTrie end

struct Engine_BitTrie <: AbstractAlgorithm_BitTrie
    checked::Bool
end

Engine_BitTrie() = Engine_BitTrie(true)
algorithm_slug(::Engine_BitTrie) = :binary_trie_max_xor_jl_d64
