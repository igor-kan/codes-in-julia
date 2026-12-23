abstract type AbstractAlgorithm_NwAlign end

struct Engine_NwAlign <: AbstractAlgorithm_NwAlign
    checked::Bool
end

Engine_NwAlign() = Engine_NwAlign(true)
algorithm_slug(::Engine_NwAlign) = :needleman_wunsch_jl_d73
