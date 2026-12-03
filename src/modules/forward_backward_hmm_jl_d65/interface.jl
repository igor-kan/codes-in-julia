abstract type AbstractAlgorithm_ForwardBackward end

struct Engine_ForwardBackward <: AbstractAlgorithm_ForwardBackward
    checked::Bool
end

Engine_ForwardBackward() = Engine_ForwardBackward(true)
algorithm_slug(::Engine_ForwardBackward) = :forward_backward_hmm_jl_d65
