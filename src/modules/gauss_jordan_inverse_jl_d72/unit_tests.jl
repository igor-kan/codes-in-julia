using Test
@testset "gauss_jordan_inverse_jl_d72_unit" begin
    @test validate_nonempty_GaussJordanInv([1.0]) == 1
    A = [4.0 7.0; 2.0 6.0]
    res = gauss_jordan_inverse(A)
    verify_close_GaussJordanInv(res.inverse[1, 1], 0.6, 1e-12)
    verify_close_GaussJordanInv(res.inverse[1, 2], -0.7, 1e-12)
    verify_close_GaussJordanInv(res.inverse[2, 1], -0.2, 1e-12)
    verify_close_GaussJordanInv(res.inverse[2, 2], 0.4, 1e-12)
    @test res.rank == 2
    @test_throws GaussJordanInvError gauss_jordan_inverse([1.0 2.0; 2.0 4.0])
end
