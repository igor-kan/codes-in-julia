using Test
@testset "romberg_quadrature_jl_d71_unit" begin
    @test validate_nonempty_Romberg([1.0]) == 1
    verify_close_Romberg(romberg_integrate(x -> x^2, 0.0, 1.0, RombergConfigD71(4)), 1.0 / 3.0, 1e-10)
    verify_close_Romberg(romberg_integrate(x -> 2.0 * x + 1.0, 0.0, 2.0, RombergConfigD71(1)), 6.0, 1e-12)
    verify_close_Romberg(romberg_integrate(x -> x^3, 0.0, 2.0, RombergConfigD71(3)), 4.0, 1e-9)
    @test romberg_integrate(x -> 5.0, 0.0, 1.0, RombergConfigD71(3)) > 0.0
end
