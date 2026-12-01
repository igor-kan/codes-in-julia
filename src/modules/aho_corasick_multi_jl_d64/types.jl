mutable struct AhoNode
    children::Dict{Char, Int}
    fail::Int
    outputs::Vector{Int}
end

mutable struct AhoAutomaton
    nodes::Vector{AhoNode}
    patterns::Vector{String}
end

struct ModuleMeta_AhoCorasick
    slug::Symbol
    version::Int
end
