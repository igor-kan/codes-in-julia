using Test
@testset "n_queens_backtracking_jl_d64_unit" begin
    @test validate_nonempty_NQueens([1.0]) == 1
    verify_close_NQueens(Float64(n_queens_count(4)), 2.0, 0.0)
    verify_close_NQueens(Float64(n_queens_count(6)), 4.0, 0.0)
    sols = n_queens_solutions(4)
    @test length(sols) == 2
    @test all(s -> length(s.columns) == 4, sols)
end
