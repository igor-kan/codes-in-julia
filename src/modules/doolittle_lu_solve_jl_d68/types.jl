struct LuFactorizationD68
    n::Int
    lu::Matrix{Float64}
    perm::Vector{Int}
    sign::Int
end

struct ModuleMeta_DoolittleLU
    slug::Symbol
    version::Int
end
