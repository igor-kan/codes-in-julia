using Test
@testset "bisection_root_jl_d67_unit" begin
    @test validate_nonempty_BisectionRoot([1.0]) == 1
    root = bisection_root(x -> x^2 - 2.0, 0.0, 2.0, BisectionConfigJ67(1e-12, 200))
    verify_close_BisectionRoot(root, sqrt(2.0), 1e-9)
    cubic = bisection_root(x -> x^3 - x - 2.0, 1.0, 2.0, BisectionConfigJ67(1e-12, 200))
    verify_close_BisectionRoot(cubic, 1.5213797068045676, 1e-7)
end
