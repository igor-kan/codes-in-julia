abstract type AbstractAlgorithm_Majority end

struct Engine_Majority <: AbstractAlgorithm_Majority
    checked::Bool
end

Engine_Majority() = Engine_Majority(true)
algorithm_slug(::Engine_Majority) = :boyer_moore_majority_jl_d63
