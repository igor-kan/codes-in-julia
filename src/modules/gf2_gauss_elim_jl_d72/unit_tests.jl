using Test
@testset "gf2_gauss_elim_jl_d72_unit" begin
    @test validate_nonempty_Gf2Gauss([1.0]) == 1
    A = Bool[1 1 0; 0 1 1; 1 0 1]
    info = gf2_rank(A)
    @test info.rank == 2
    x = gf2_solve(A, Bool[1, 1, 0])
    @test x == Bool[0, 1, 0]
    @test_throws Gf2GaussError gf2_solve(Bool[1 0; 1 0], Bool[1, 0])
    @test length(info.pivot_cols) == 2
end
