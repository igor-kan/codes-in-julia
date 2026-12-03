abstract type AbstractAlgorithm_Hierholzer end

struct Engine_Hierholzer <: AbstractAlgorithm_Hierholzer
    checked::Bool
end

Engine_Hierholzer() = Engine_Hierholzer(true)
algorithm_slug(::Engine_Hierholzer) = :hierholzer_euler_circuit_jl_d65
