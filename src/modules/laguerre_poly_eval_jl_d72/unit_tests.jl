using Test
@testset "laguerre_poly_eval_jl_d72_unit" begin
    @test validate_nonempty_LaguerreBasis([1.0]) == 1
    verify_close_LaguerreBasis(laguerre_eval(2, 0.0), 1.0, 1e-14)
    verify_close_LaguerreBasis(laguerre_eval(2, 1.0), -0.5, 1e-14)
    verify_close_LaguerreBasis(laguerre_eval(1, 2.0), -1.0, 1e-14)
    verify_close_LaguerreBasis(laguerre_series_eval([2.0, 3.0, 4.0], 0.0), 9.0, 1e-14)
    @test LaguerreBasisD72(4).degree == 4
end
