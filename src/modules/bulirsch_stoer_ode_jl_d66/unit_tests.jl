using Test
@testset "bulirsch_stoer_ode_jl_d66_unit" begin
    @test validate_nonempty_BulirschStoer([1.0]) == 1
    cfg = BsConfigJ66(8, 1e-11)
    yf = bulirsch_stoer((t, y) -> y, 0.0, 1.0, 1.0, cfg)
    verify_close_BulirschStoer(yf, exp(1.0), 1e-6)
    lin = bulirsch_stoer((t, y) -> 2.0 * t, 0.0, 1.0, 0.0, BsConfigJ66(6, 1e-11))
    verify_close_BulirschStoer(lin, 1.0, 1e-8)
end
