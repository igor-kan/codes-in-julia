using Test
@testset "newton_divided_difference_jl_d68_props" begin
    @test sum(parallel_norms_DivDiff([[1.0, 2.0], [3.0]])) == 14.0
    xs = [-1.0, 0.0, 1.0, 2.0]
    ys = [x^3 - 2.0 * x + 1.0 for x in xs]
    tab = divided_differences(xs, ys)
    for t in [-0.5, 0.25, 1.5]
        verify_close_DivDiff(eval_newton_poly(tab, t), t^3 - 2.0 * t + 1.0, 1e-9)
    end
    @test length(tab.coef) == 4
end
