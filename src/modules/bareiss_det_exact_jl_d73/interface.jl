abstract type AbstractAlgorithm_BareissDet end

struct Engine_BareissDet <: AbstractAlgorithm_BareissDet
    checked::Bool
end

Engine_BareissDet() = Engine_BareissDet(true)
algorithm_slug(::Engine_BareissDet) = :bareiss_det_exact_jl_d73
