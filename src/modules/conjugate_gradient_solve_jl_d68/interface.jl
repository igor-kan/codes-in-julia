abstract type AbstractAlgorithm_ConjGrad end

struct Engine_ConjGrad <: AbstractAlgorithm_ConjGrad
    checked::Bool
end

Engine_ConjGrad() = Engine_ConjGrad(true)
algorithm_slug(::Engine_ConjGrad) = :conjugate_gradient_solve_jl_d68
