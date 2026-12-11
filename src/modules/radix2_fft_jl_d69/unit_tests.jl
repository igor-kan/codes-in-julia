using Test
@testset "radix2_fft_jl_d69_unit" begin
    @test validate_nonempty_FftD69([1.0]) == 1
    dc = fft_radix2([1.0, 1.0, 1.0, 1.0])
    verify_close_FftD69(dc.re[1], 4.0, 1e-12)
    verify_close_FftD69(abs(dc.re[2]) + abs(dc.im[2]), 0.0, 1e-12)
    alt = fft_radix2([1.0, -1.0, 1.0, -1.0])
    verify_close_FftD69(alt.re[3], 4.0, 1e-12)
    verify_close_FftD69(abs(alt.re[1]), 0.0, 1e-12)
end
