struct LagMesh
    xs::Vector{Float64}
    weights::Vector{Float64}
    degree::Int
end

struct ModuleMeta_BaryLag
    slug::Symbol
    version::Int
end
