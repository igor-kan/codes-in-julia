abstract type AbstractAlgorithm_Pwr24 end

struct Engine_Pwr24 <: AbstractAlgorithm_Pwr24
    checked::Bool
end

Engine_Pwr24() = Engine_Pwr24(true)
algorithm_slug(::Engine_Pwr24) = :power_eig_jl_d1224
