abstract type AbstractAlgorithm_GaussHermite end

struct Engine_GaussHermite <: AbstractAlgorithm_GaussHermite
    checked::Bool
end

Engine_GaussHermite() = Engine_GaussHermite(true)
algorithm_slug(::Engine_GaussHermite) = :gauss_hermite_quad_jl_d73
