using Test
@testset "n_queens_backtracking_jl_d64_props" begin
    @test sum(parallel_norms_NQueens([[1.0, 2.0], [3.0]])) == 14.0
    @test n_queens_count(0) == 1
    @test n_queens_count(1) == 1
    @test n_queens_count(2) == 0
    @test n_queens_count(3) == 0
    @test n_queens_count(8) == 92
    @test length(n_queens_solutions(5)) == 10
end
