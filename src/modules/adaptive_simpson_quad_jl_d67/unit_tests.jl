using Test
@testset "adaptive_simpson_quad_jl_d67_unit" begin
    @test validate_nonempty_AdaptiveSimpson([1.0]) == 1
    q = adaptive_simpson(x -> x^2, 0.0, 3.0, SimpsonConfigJ67(1e-10, 40))
    verify_close_AdaptiveSimpson(q, 9.0, 1e-8)
    s = adaptive_simpson(x -> sin(x), 0.0, pi, SimpsonConfigJ67(1e-10, 40))
    verify_close_AdaptiveSimpson(s, 2.0, 1e-8)
end
