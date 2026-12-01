abstract type AbstractAlgorithm_Kruskal end

struct Engine_Kruskal <: AbstractAlgorithm_Kruskal
    checked::Bool
end

Engine_Kruskal() = Engine_Kruskal(true)
algorithm_slug(::Engine_Kruskal) = :kruskal_mst_dsu_jl_d64
