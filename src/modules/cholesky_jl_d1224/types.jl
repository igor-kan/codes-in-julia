struct CholFactor
    l::Matrix{Float64}
    dim::Int
    min_diag::Float64
end

struct ModuleMeta_Chol24
    slug::Symbol
    version::Int
end
