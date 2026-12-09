using Test
@testset "conjugate_gradient_solve_jl_d68_props" begin
    @test sum(parallel_norms_ConjGrad([[1.0, 2.0], [3.0]])) == 14.0
    A = [5.0 1.0 0.0; 1.0 4.0 1.0; 0.0 1.0 3.0]
    b = [1.0, 2.0, 3.0]
    x = conjugate_gradient(A, b, CgConfigD68(1e-11, 200))
    verify_close_ConjGrad(maximum(abs.(A * x .- b)), 0.0, 1e-7)
    @test length(x) == 3
    zero = conjugate_gradient(A, zeros(3), CgConfigD68(1e-10, 10))
    verify_close_ConjGrad(maximum(abs.(zero)), 0.0, 1e-12)
end
