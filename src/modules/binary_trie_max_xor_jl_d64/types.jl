mutable struct BitTrieNode
    child::Vector{Int}
end

mutable struct BitTrie
    nodes::Vector{BitTrieNode}
    bits::Int
end

struct ModuleMeta_BitTrie
    slug::Symbol
    version::Int
end
