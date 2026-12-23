struct CgSolution
    x::Vector{Float64}
    resid::Float64
    iters::Int
end

struct ModuleMeta_ConjGrad
    slug::Symbol
    version::Int
end
