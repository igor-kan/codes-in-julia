abstract type AbstractAlgorithm_Romb24 end

struct Engine_Romb24 <: AbstractAlgorithm_Romb24
    checked::Bool
end

Engine_Romb24() = Engine_Romb24(true)
algorithm_slug(::Engine_Romb24) = :romberg_jl_d1224
