using Test
@testset "gauss_jordan_inverse_jl_d72_props" begin
    @test sum(parallel_norms_GaussJordanInv([[1.0, 2.0], [3.0]])) == 14.0
    A = [2.0 1.0 0.0; 1.0 3.0 1.0; 0.0 1.0 4.0]
    res = gauss_jordan_inverse(A)
    prod = A * res.inverse
    for i in 1:3, j in 1:3
        target = i == j ? 1.0 : 0.0
        verify_close_GaussJordanInv(prod[i, j], target, 1e-10)
    end
    B = [5.0 2.0; 1.0 4.0]
    invb = gauss_jordan_inverse(B).inverse
    verify_close_GaussJordanInv(invb[1, 1], 4.0 / 18.0, 1e-12)
end
