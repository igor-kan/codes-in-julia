abstract type AbstractAlgorithm_Welf24 end

struct Engine_Welf24 <: AbstractAlgorithm_Welf24
    checked::Bool
end

Engine_Welf24() = Engine_Welf24(true)
algorithm_slug(::Engine_Welf24) = :welford_jl_d1224
