struct HmmModelJ65
    start::Vector{Float64}
    trans::Matrix{Float64}
    emit::Matrix{Float64}
end

struct HmmPosteriorJ65
    alpha::Matrix{Float64}
    beta::Matrix{Float64}
    posterior::Matrix{Float64}
end

struct ModuleMeta_ForwardBackward
    slug::Symbol
    version::Int
end
