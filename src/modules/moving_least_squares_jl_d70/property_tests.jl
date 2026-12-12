using Test
@testset "moving_least_squares_jl_d70_props" begin
    @test sum(parallel_norms_MlsFit([[1.0, 2.0], [3.0]])) == 14.0
    xs = collect(range(-2.0, 2.0; length = 9))
    const_ys = fill(7.0, length(xs))
    for t in (-1.7, 0.0, 0.8)
        verify_close_MlsFit(moving_least_squares(xs, const_ys, t, MlsConfigD70(0.7)), 7.0, 1e-12)
    end
    aff_ys = [3.0 - 0.5 * x for x in xs]
    verify_close_MlsFit(moving_least_squares(xs, aff_ys, 1.25, MlsConfigD70(0.9)), 3.0 - 0.625, 1e-10)
end
