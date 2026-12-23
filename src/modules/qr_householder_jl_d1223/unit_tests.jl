using Test
@testset "qr_householder_jl_d1223_unit" begin
    @test validate_nonempty_HouseQR([1.0]) == 1
    a = [1.0 1.0; 1.0 0.0; 0.0 1.0]
    qr = householder_qr(a)
    verify_close_HouseQR(maximum(abs.(qr.q * qr.r .- a)), 0.0, 1e-12)
end
