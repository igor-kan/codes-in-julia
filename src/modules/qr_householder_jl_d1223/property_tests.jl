using Test
@testset "qr_householder_jl_d1223_props" begin
    @test sum(parallel_norms_HouseQR([[1.0, 2.0], [3.0]])) == 14.0
    a = [2.0 1.0 0.0; 1.0 3.0 1.0; 0.0 1.0 4.0]
    qr = householder_qr(a)
    err = maximum(abs.(qr.q' * qr.q .- [1.0 0.0 0.0; 0.0 1.0 0.0; 0.0 0.0 1.0]))
    verify_close_HouseQR(err, 0.0, 1e-11)
end
