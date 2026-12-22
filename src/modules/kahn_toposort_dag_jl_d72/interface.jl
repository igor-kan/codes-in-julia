abstract type AbstractAlgorithm_KahnTopo end

struct Engine_KahnTopo <: AbstractAlgorithm_KahnTopo
    checked::Bool
end

Engine_KahnTopo() = Engine_KahnTopo(true)
algorithm_slug(::Engine_KahnTopo) = :kahn_toposort_dag_jl_d72
