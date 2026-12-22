using Test
@testset "laguerre_poly_eval_jl_d72_props" begin
    @test sum(parallel_norms_LaguerreBasis([[1.0, 2.0], [3.0]])) == 14.0
    for x in 0.0:0.25:1.0
        expected = 1.0 - 3.0 * x + 1.5 * x^2 - x^3 / 6.0
        verify_close_LaguerreBasis(laguerre_eval(3, x), expected, 1e-13)
    end
    for c in (0.0, 0.5, 2.0, -1.0)
        lhs = laguerre_series_eval([1.0, 0.0, 0.0, c], 0.75)
        rhs = laguerre_eval(0, 0.75) + c * laguerre_eval(3, 0.75)
        verify_close_LaguerreBasis(lhs, rhs, 1e-13)
    end
end
