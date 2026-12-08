abstract type AbstractAlgorithm_HaltonQmc end

struct Engine_HaltonQmc <: AbstractAlgorithm_HaltonQmc
    checked::Bool
end

Engine_HaltonQmc() = Engine_HaltonQmc(true)
algorithm_slug(::Engine_HaltonQmc) = :halton_quasi_mc_jl_d66
