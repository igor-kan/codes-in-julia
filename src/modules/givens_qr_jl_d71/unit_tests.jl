using Test
@testset "givens_qr_jl_d71_unit" begin
    @test validate_nonempty_GivensQr([1.0]) == 1
    A = [3.0 1.0; 4.0 2.0]
    res = givens_qr(A)
    verify_close_GivensQr(res.R[2, 1], 0.0, 1e-12)
    verify_close_GivensQr(res.R[1, 1], 5.0, 1e-12)
    for i in 1:2, j in 1:2
        s = res.Q[i, 1] * res.R[1, j] + res.Q[i, 2] * res.R[2, j]
        verify_close_GivensQr(s, A[i, j], 1e-12)
    end
    @test size(res.Q) == (2, 2)
end
