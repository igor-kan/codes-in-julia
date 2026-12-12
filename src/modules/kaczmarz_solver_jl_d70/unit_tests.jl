using Test
@testset "kaczmarz_solver_jl_d70_unit" begin
    @test validate_nonempty_Kaczmarz([1.0]) == 1
    A = [2.0 0.0; 0.0 4.0]
    x = kaczmarz_solve(A, [6.0, 8.0], KaczmarzConfigD70(20, 1e-12))
    verify_close_Kaczmarz(x[1], 3.0, 1e-9)
    verify_close_Kaczmarz(x[2], 2.0, 1e-9)
    B = [1.0 1.0; 1.0 -1.0]
    y = kaczmarz_solve(B, [4.0, 0.0], KaczmarzConfigD70(80, 1e-12))
    verify_close_Kaczmarz(y[1], 2.0, 1e-6)
    verify_close_Kaczmarz(y[2], 2.0, 1e-6)
    @test length(y) == 2
end
