using Test
@testset "halton_quasi_mc_jl_d66_unit" begin
    @test validate_nonempty_HaltonQmc([1.0]) == 1
    approx = halton_integrate(x -> x[1] * x[2], HaltonConfigJ66(2, 2000))
    verify_close_HaltonQmc(approx, 0.25, 0.01)
    verify_close_HaltonQmc(halton_integrate(x -> 1.0, HaltonConfigJ66(1, 100)), 1.0, 1e-12)
    verify_close_HaltonQmc(halton_integrate(x -> x[1], HaltonConfigJ66(1, 1000)), 0.5, 0.01)
end
