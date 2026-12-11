abstract type AbstractAlgorithm_SimpsonD69 end

struct Engine_SimpsonD69 <: AbstractAlgorithm_SimpsonD69
    checked::Bool
end

Engine_SimpsonD69() = Engine_SimpsonD69(true)
algorithm_slug(::Engine_SimpsonD69) = :adaptive_simpson_jl_d69
