using Test
@testset "lagrange_interp_jl_d1223_props" begin
    @test sum(parallel_norms_BaryLag([[1.0, 2.0], [3.0]])) == 14.0
    xs = [-1.0, 0.0, 2.0, 4.0]
    ys = [2.0 * x^3 - x + 5.0 for x in xs]
    m = build_lagrange(xs)
    verify_close_BaryLag(eval_lagrange(m, ys, 1.0), 6.0, 1e-11)
end
