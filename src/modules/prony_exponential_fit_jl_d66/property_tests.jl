using Test
@testset "prony_exponential_fit_jl_d66_props" begin
    @test sum(parallel_norms_Prony([[1.0, 2.0], [3.0]])) == 14.0
    samples = [1.5 * 3.0^(m - 1) for m in 1:12]
    model = prony_fit(samples, 1)
    @test length(model.poles) == 1
    verify_close_Prony(abs(model.poles[1] - 3.0), 0.0, 1e-7)
    verify_close_Prony(maximum(abs.(prony_samples(model, 12) .- samples)), 0.0, 1e-6)
    @test_throws PronyError prony_fit([1.0, 2.0], 2)
end
