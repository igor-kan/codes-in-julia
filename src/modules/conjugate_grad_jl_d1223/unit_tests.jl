using Test
@testset "conjugate_grad_jl_d1223_unit" begin
    @test validate_nonempty_ConjGrad([1.0]) == 1
    a = [4.0 1.0; 1.0 3.0]
    sol = cg_solve(a, [1.0, 2.0])
    verify_close_ConjGrad(sol.x[1], 1.0 / 11.0, 1e-9)
    verify_close_ConjGrad(sol.x[2], 7.0 / 11.0, 1e-9)
end
