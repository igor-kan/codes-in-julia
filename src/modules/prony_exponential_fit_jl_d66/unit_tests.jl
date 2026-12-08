using Test
@testset "prony_exponential_fit_jl_d66_unit" begin
    @test validate_nonempty_Prony([1.0]) == 1
    samples = [2.0 * 1.0^(m - 1) + 3.0 * 0.5^(m - 1) for m in 1:10]
    model = prony_fit(samples, 2)
    recon = prony_samples(model, 10)
    verify_close_Prony(maximum(abs.(recon .- samples)), 0.0, 1e-7)
    geo = [3.0 * 2.0^(m - 1) for m in 1:8]
    gmodel = prony_fit(geo, 1)
    verify_close_Prony(abs(gmodel.poles[1] - 2.0), 0.0, 1e-8)
    verify_close_Prony(real(gmodel.amplitudes[1]), 3.0, 1e-8)
end
