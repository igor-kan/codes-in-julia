abstract type AbstractAlgorithm_Sturm end

struct Engine_Sturm <: AbstractAlgorithm_Sturm
    checked::Bool
end

Engine_Sturm() = Engine_Sturm(true)
algorithm_slug(::Engine_Sturm) = :sturm_sequence_roots_jl_d66
