using Test
@testset "gmres_krylov_solver_jl_d65_props" begin
    @test sum(parallel_norms_Gmres([[1.0, 2.0], [3.0]])) == 14.0
    A2 = [4.0 1.0 0.0; 1.0 3.0 1.0; 0.0 1.0 2.0]
    b2 = [1.0, 2.0, 3.0]
    r2 = gmres_solve(A2, b2)
    @test sqrt(sum(abs2, A2 * r2.x - b2)) <= 1e-8
    zero_b = gmres_solve(A2, zeros(3))
    @test zero_b.iters == 0
    @test zero_b.residual == 0.0
end
