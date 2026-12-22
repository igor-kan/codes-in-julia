using Test
@testset "boole_composite_quad_jl_d72_unit" begin
    @test validate_nonempty_BooleRule([1.0]) == 1
    verify_close_BooleRule(boole_integrate(x -> x^2, 0.0, 1.0, BooleConfigD72(1)), 1.0 / 3.0, 1e-12)
    verify_close_BooleRule(boole_integrate(x -> 5.0, -1.0, 2.0, BooleConfigD72(2)), 15.0, 1e-12)
    verify_close_BooleRule(boole_integrate(x -> x^4, 0.0, 2.0, BooleConfigD72(1)), 32.0 / 5.0, 1e-11)
    @test_throws BooleRuleError boole_integrate(x -> x, 0.0, 1.0, BooleConfigD72(0))
end
