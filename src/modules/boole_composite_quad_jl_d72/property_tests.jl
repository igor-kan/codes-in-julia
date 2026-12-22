using Test
@testset "boole_composite_quad_jl_d72_props" begin
    @test sum(parallel_norms_BooleRule([[1.0, 2.0], [3.0]])) == 14.0
    for a in 0.0:0.5:1.0
        for b in 2.0:0.5:3.0
            exact = (b^6 - a^6) / 6.0
            approx = boole_integrate(x -> x^5, a, b, BooleConfigD72(2))
            verify_close_BooleRule(approx, exact, 1e-10)
        end
    end
    left = boole_integrate(x -> x^3 + 1.0, 0.0, 1.0, BooleConfigD72(1))
    right = boole_integrate(x -> x^3 + 1.0, 1.0, 2.0, BooleConfigD72(1))
    whole = boole_integrate(x -> x^3 + 1.0, 0.0, 2.0, BooleConfigD72(2))
    verify_close_BooleRule(left + right, whole, 1e-12)
end
