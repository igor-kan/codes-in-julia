using Test
@testset "romberg_integration_jl_d68_props" begin
    @test sum(parallel_norms_Romberg([[1.0, 2.0], [3.0]])) == 14.0
    e = romberg_integrate(x -> exp(x), 0.0, 1.0, RombergConfigD68(10, 1e-12))
    verify_close_Romberg(e, exp(1.0) - 1.0, 1e-8)
    lin = romberg_integrate(x -> 3.0 * x + 1.0, 0.0, 2.0, RombergConfigD68(6, 1e-12))
    verify_close_Romberg(lin, 8.0, 1e-9)
    @test romberg_integrate(x -> 1.0, 0.0, 5.0, RombergConfigD68(4, 1e-12)) ≈ 5.0
end
