using Test
@testset "romberg_quadrature_jl_d71_props" begin
    @test sum(parallel_norms_Romberg([[1.0, 2.0], [3.0]])) == 14.0
    for a in 0.0:0.5:1.0
        for b in 2.0:0.5:3.0
            exact = 0.5 * b^2 - 0.5 * a^2
            approx = romberg_integrate(x -> x, a, b, RombergConfigD71(2))
            verify_close_Romberg(approx, exact, 1e-10)
        end
    end
    verify_close_Romberg(romberg_integrate(x -> 1.0, -1.0, 1.0, RombergConfigD71(5)), 2.0, 1e-12)
end
