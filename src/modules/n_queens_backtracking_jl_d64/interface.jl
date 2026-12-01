abstract type AbstractAlgorithm_NQueens end

struct Engine_NQueens <: AbstractAlgorithm_NQueens
    checked::Bool
end

Engine_NQueens() = Engine_NQueens(true)
algorithm_slug(::Engine_NQueens) = :n_queens_backtracking_jl_d64
