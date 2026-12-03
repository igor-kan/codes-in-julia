using Test
@testset "gmres_krylov_solver_jl_d65_unit" begin
    @test validate_nonempty_Gmres([1.0]) == 1
    A = [2.0 0.0; 0.0 4.0]
    b = [2.0, 8.0]
    res = gmres_solve(A, b)
    verify_close_Gmres(res.x[1], 1.0, 1e-9)
    verify_close_Gmres(res.x[2], 2.0, 1e-9)
    verify_close_Gmres(res.residual, 0.0, 1e-9)
    @test res.iters >= 1
end
