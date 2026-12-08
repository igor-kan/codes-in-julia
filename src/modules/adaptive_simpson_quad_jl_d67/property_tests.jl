using Test
@testset "adaptive_simpson_quad_jl_d67_props" begin
    @test sum(parallel_norms_AdaptiveSimpson([[1.0, 2.0], [3.0]])) == 14.0
    lin = adaptive_simpson(x -> 3.0 * x + 1.0, 0.0, 2.0, SimpsonConfigJ67(1e-9, 40))
    verify_close_AdaptiveSimpson(lin, 8.0, 1e-8)
    e = adaptive_simpson(x -> exp(x), 0.0, 1.0, SimpsonConfigJ67(1e-9, 40))
    verify_close_AdaptiveSimpson(e, exp(1.0) - 1.0, 1e-7)
    @test adaptive_simpson(x -> 1.0, 0.0, 5.0, SimpsonConfigJ67(1e-10, 20)) ≈ 5.0
end
