using Test
@testset "newton_raphson_root_jl_d67_props" begin
    @test sum(parallel_norms_NewtonRaphson([[1.0, 2.0], [3.0]])) == 14.0
    cube = newton_raphson_root(x -> x^3 - 8.0, x -> 3.0 * x^2, 1.0, NewtonConfigJ67(1e-12, 100))
    verify_close_NewtonRaphson(cube, 2.0, 1e-8)
    res = newton_raphson_root(x -> exp(x) - 2.0, x -> exp(x), 0.0, NewtonConfigJ67(1e-12, 100))
    verify_close_NewtonRaphson(exp(res), 2.0, 1e-8)
    @test abs(newton_raphson_root(x -> x - 4.0, x -> 1.0, 0.0, NewtonConfigJ67(1e-12, 50)) - 4.0) < 1e-12
end
