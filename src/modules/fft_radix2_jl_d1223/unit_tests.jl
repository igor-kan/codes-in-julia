using Test
@testset "fft_radix2_jl_d1223_unit" begin
    @test validate_nonempty_FftRadix2([1.0]) == 1
    sig = ComplexF64[1.0, 2.0, 3.0, 4.0]
    rec = fft_r2(fft_r2(sig); invert = true)
    verify_close_FftRadix2(maximum(abs.(rec .- sig)), 0.0, 1e-12)
end
