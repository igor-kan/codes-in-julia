abstract type AbstractAlgorithm_FloydCycle end

struct Engine_FloydCycle <: AbstractAlgorithm_FloydCycle
    checked::Bool
end

Engine_FloydCycle() = Engine_FloydCycle(true)
algorithm_slug(::Engine_FloydCycle) = :floyd_cycle_detection_jl_d72
