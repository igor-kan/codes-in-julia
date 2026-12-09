using Test
@testset "romberg_integration_jl_d68_unit" begin
    @test validate_nonempty_Romberg([1.0]) == 1
    q = romberg_integrate(x -> x^2, 0.0, 3.0, RombergConfigD68(8, 1e-12))
    verify_close_Romberg(q, 9.0, 1e-9)
    s = romberg_integrate(x -> sin(x), 0.0, pi, RombergConfigD68(10, 1e-12))
    verify_close_Romberg(s, 2.0, 1e-9)
end
