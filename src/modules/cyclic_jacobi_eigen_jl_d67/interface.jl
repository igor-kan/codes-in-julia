abstract type AbstractAlgorithm_JacobiEigen end

struct Engine_JacobiEigen <: AbstractAlgorithm_JacobiEigen
    checked::Bool
end

Engine_JacobiEigen() = Engine_JacobiEigen(true)
algorithm_slug(::Engine_JacobiEigen) = :cyclic_jacobi_eigen_jl_d67
