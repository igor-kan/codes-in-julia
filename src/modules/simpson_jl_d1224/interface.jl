abstract type AbstractAlgorithm_Simp24 end

struct Engine_Simp24 <: AbstractAlgorithm_Simp24
    checked::Bool
end

Engine_Simp24() = Engine_Simp24(true)
algorithm_slug(::Engine_Simp24) = :simpson_jl_d1224
