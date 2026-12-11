struct JacobiConfigD69
    tol::Float64
    max_sweeps::Int
end

struct JacobiEigResultD69
    values::Vector{Float64}
    vectors::Matrix{Float64}
    sweeps::Int
end

struct ModuleMeta_JacobiEig
    slug::Symbol
    version::Int
end
