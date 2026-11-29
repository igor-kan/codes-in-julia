abstract type AbstractAlgorithm_Manacher end

struct Engine_Manacher <: AbstractAlgorithm_Manacher
    checked::Bool
end

Engine_Manacher() = Engine_Manacher(true)
algorithm_slug(::Engine_Manacher) = :manacher_palindrome_jl_d62
