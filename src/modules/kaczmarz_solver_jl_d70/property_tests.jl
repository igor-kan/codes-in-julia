using Test
@testset "kaczmarz_solver_jl_d70_props" begin
    @test sum(parallel_norms_Kaczmarz([[1.0, 2.0], [3.0]])) == 14.0
    A = [4.0 1.0 0.0; 1.0 3.0 1.0; 0.0 1.0 2.0]
    b = [1.0, 2.0, 3.0]
    x = kaczmarz_solve(A, b, KaczmarzConfigD70(400, 1e-13))
    verify_close_Kaczmarz(sqrt(sum(abs2, A * x - b)), 0.0, 1e-6)
    @test all(isfinite, x)
    @test length(x) == 3
end
