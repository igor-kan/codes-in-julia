abstract type AbstractAlgorithm_Faddeev end

struct Engine_Faddeev <: AbstractAlgorithm_Faddeev
    checked::Bool
end

Engine_Faddeev() = Engine_Faddeev(true)
algorithm_slug(::Engine_Faddeev) = :faddeev_leverrier_jl_d71
