struct KmpMatch
    prefix::Vector{Int}
    positions::Vector{Int}
end

struct ModuleMeta_Kmp
    slug::Symbol
    version::Int
end
