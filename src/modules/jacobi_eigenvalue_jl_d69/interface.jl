abstract type AbstractAlgorithm_JacobiEig end

struct Engine_JacobiEig <: AbstractAlgorithm_JacobiEig
    checked::Bool
end

Engine_JacobiEig() = Engine_JacobiEig(true)
algorithm_slug(::Engine_JacobiEig) = :jacobi_eigenvalue_jl_d69
