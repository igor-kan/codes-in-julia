using Test
@testset "conjugate_grad_jl_d1223_props" begin
    @test sum(parallel_norms_ConjGrad([[1.0, 2.0], [3.0]])) == 14.0
    a = [5.0 1.0 0.0; 1.0 4.0 1.0; 0.0 1.0 3.0]
    sol = cg_solve(a, [6.0, 6.0, 4.0])
    verify_close_ConjGrad(sol.resid, 0.0, 1e-9)
end
