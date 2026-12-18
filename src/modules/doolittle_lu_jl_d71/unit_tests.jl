using Test
@testset "doolittle_lu_jl_d71_unit" begin
    @test validate_nonempty_DoolittleLu([1.0]) == 1
    A = [2.0 1.0; 4.0 3.0]
    f = doolittle_lu(A)
    verify_close_DoolittleLu(f.L[2, 1], 2.0, 1e-12)
    verify_close_DoolittleLu(f.U[1, 2], 1.0, 1e-12)
    verify_close_DoolittleLu(f.U[2, 2], 1.0, 1e-12)
    x = lu_solve(f, [5.0, 11.0])
    verify_close_DoolittleLu(x[1], 2.0, 1e-12)
    verify_close_DoolittleLu(x[2], 1.0, 1e-12)
    @test length(x) == 2
end
