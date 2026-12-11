using Test
@testset "radix2_fft_jl_d69_props" begin
    @test sum(parallel_norms_FftD69([[1.0, 2.0], [3.0]])) == 14.0
    sig = [1.0, 2.0, 3.0, 4.0]
    r = fft_radix2(sig)
    energy = sum(abs2, sig)
    spectral = sum(r.re[i]^2 + r.im[i]^2 for i in eachindex(r.re))
    verify_close_FftD69(spectral, 4.0 * energy, 1e-9)
    verify_close_FftD69(r.re[2], r.re[4], 1e-12)
    verify_close_FftD69(r.im[2], -r.im[4], 1e-12)
    @test length(fft_radix2([1.0, 2.0, 3.0]).re) == 4
end
