abstract type AbstractAlgorithm_HeldKarp end

struct Engine_HeldKarp <: AbstractAlgorithm_HeldKarp
    checked::Bool
end

Engine_HeldKarp() = Engine_HeldKarp(true)
algorithm_slug(::Engine_HeldKarp) = :held_karp_tsp_dp_jl_d65
