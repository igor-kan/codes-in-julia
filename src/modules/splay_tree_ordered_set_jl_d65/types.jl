mutable struct SplayNodeJ65
    key::Int64
    kids::Vector{Union{Nothing, SplayNodeJ65}}
end

mutable struct SplayTreeJ65
    root::Union{Nothing, SplayNodeJ65}
    count::Int
end

struct ModuleMeta_SplaySeq
    slug::Symbol
    version::Int
end
