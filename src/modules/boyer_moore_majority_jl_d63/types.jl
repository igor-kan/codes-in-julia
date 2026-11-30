struct MajorityResult
    candidate::Union{Nothing, Int64}
    count::Int
    verified::Bool
end

struct ModuleMeta_Majority
    slug::Symbol
    version::Int
end
