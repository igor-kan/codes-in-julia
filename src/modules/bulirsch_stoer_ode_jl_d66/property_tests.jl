using Test
@testset "bulirsch_stoer_ode_jl_d66_props" begin
    @test sum(parallel_norms_BulirschStoer([[1.0, 2.0], [3.0]])) == 14.0
    @test bulirsch_stoer((t, y) -> 0.0, 0.0, 3.0, 4.5, BsConfigJ66(6, 1e-10)) == 4.5
    @test abs(bulirsch_stoer((t, y) -> 1.0, 0.0, 5.0, 0.0, BsConfigJ66(6, 1e-10)) - 5.0) < 1e-9
    @test abs(bulirsch_stoer((t, y) -> -y, 0.0, 1.0, 2.0, BsConfigJ66(6, 1e-10)) - 2.0 / exp(1.0)) < 1e-6
end
