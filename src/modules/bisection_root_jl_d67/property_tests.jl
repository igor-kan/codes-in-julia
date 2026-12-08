using Test
@testset "bisection_root_jl_d67_props" begin
    @test sum(parallel_norms_BisectionRoot([[1.0, 2.0], [3.0]])) == 14.0
    r = bisection_root(x -> cos(x) - x, 0.0, 1.0, BisectionConfigJ67(1e-12, 200))
    verify_close_BisectionRoot(cos(r) - r, 0.0, 1e-9)
    neg = bisection_root(x -> x + 3.0, -5.0, 0.0, BisectionConfigJ67(1e-10, 100))
    verify_close_BisectionRoot(neg, -3.0, 1e-8)
    @test -5.0 <= neg <= 0.0
end
