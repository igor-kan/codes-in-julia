using Test
@testset "newton_raphson_root_jl_d67_unit" begin
    @test validate_nonempty_NewtonRaphson([1.0]) == 1
    root = newton_raphson_root(x -> x^2 - 2.0, x -> 2.0 * x, 1.0, NewtonConfigJ67(1e-12, 50))
    verify_close_NewtonRaphson(root, sqrt(2.0), 1e-10)
    cosroot = newton_raphson_root(x -> cos(x) - x, x -> -sin(x) - 1.0, 0.5, NewtonConfigJ67(1e-12, 50))
    verify_close_NewtonRaphson(cosroot, 0.7390851332151607, 1e-9)
end
