abstract type AbstractAlgorithm_SplineD69 end

struct Engine_SplineD69 <: AbstractAlgorithm_SplineD69
    checked::Bool
end

Engine_SplineD69() = Engine_SplineD69(true)
algorithm_slug(::Engine_SplineD69) = :natural_cubic_spline_jl_d69
