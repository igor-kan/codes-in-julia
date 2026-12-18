using Test
@testset "givens_qr_jl_d71_props" begin
    @test sum(parallel_norms_GivensQr([[1.0, 2.0], [3.0]])) == 14.0
    A = [1.0 2.0 3.0; 4.0 5.0 6.0; 7.0 8.0 10.0]
    res = givens_qr(A)
    for i in 1:3, j in 1:3
        s = 0.0
        for t in 1:3
            s += res.Q[i, t] * res.R[t, j]
        end
        verify_close_GivensQr(s, A[i, j], 1e-10)
    end
    for p in 1:3, q in 1:3
        dot = 0.0
        for t in 1:3
            dot += res.Q[t, p] * res.Q[t, q]
        end
        verify_close_GivensQr(dot, p == q ? 1.0 : 0.0, 1e-10)
    end
end
