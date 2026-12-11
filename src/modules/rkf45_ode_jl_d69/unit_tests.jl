using Test
@testset "rkf45_ode_jl_d69_unit" begin
    @test validate_nonempty_Rkf45([1.0]) == 1
    e = solve_rkf45((t, y) -> y, 0.0, 1.0, 1.0, RkfConfigD69(1e-8, 1e-10, 0.1))
    verify_close_Rkf45(e, exp(1.0), 1e-6)
    p = solve_rkf45((t, y) -> 2.0 * t, 0.0, 1.0, 0.0, RkfConfigD69(1e-8, 1e-10, 0.2))
    verify_close_Rkf45(p, 1.0, 1e-7)
end
