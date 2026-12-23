using Test
@testset "fft_radix2_jl_d1223_props" begin
    @test sum(parallel_norms_FftRadix2([[1.0, 2.0], [3.0]])) == 14.0
    sig = ComplexF64[1.0, 0.0, 0.0, 0.0]
    spec = fft_r2(sig)
    verify_close_FftRadix2(maximum(abs.(spec .- 1.0)), 0.0, 1e-12)
end
