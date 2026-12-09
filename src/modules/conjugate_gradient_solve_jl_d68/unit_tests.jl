using Test
@testset "conjugate_gradient_solve_jl_d68_unit" begin
    @test validate_nonempty_ConjGrad([1.0]) == 1
    A = [4.0 1.0; 1.0 3.0]
    b = [1.0, 2.0]
    x = conjugate_gradient(A, b, CgConfigD68(1e-12, 100))
    verify_close_ConjGrad(maximum(abs.(A * x .- b)), 0.0, 1e-9)
    D = [2.0 0.0 0.0; 0.0 5.0 0.0; 0.0 0.0 8.0]
    rhs = [2.0, 10.0, 24.0]
    y = conjugate_gradient(D, rhs, CgConfigD68(1e-12, 100))
    verify_close_ConjGrad(maximum(abs.(D * y .- rhs)), 0.0, 1e-9)
end
