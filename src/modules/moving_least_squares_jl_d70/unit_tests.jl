using Test
@testset "moving_least_squares_jl_d70_unit" begin
    @test validate_nonempty_MlsFit([1.0]) == 1
    xs = [0.0, 1.0, 2.0, 3.0, 4.0]
    ys = [2.0 * x + 1.0 for x in xs]
    verify_close_MlsFit(moving_least_squares(xs, ys, 1.5, MlsConfigD70(1.0)), 4.0, 1e-10)
    verify_close_MlsFit(moving_least_squares(xs, ys, -0.5, MlsConfigD70(1.5)), 0.0, 1e-10)
    @test length(xs) == 5
end
