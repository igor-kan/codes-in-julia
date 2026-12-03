struct GmresResultJ65
    x::Vector{Float64}
    iters::Int
    residual::Float64
end

struct ModuleMeta_Gmres
    slug::Symbol
    version::Int
end
