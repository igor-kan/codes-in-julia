using Test
@testset "doolittle_lu_jl_d71_props" begin
    @test sum(parallel_norms_DoolittleLu([[1.0, 2.0], [3.0]])) == 14.0
    A = [4.0 1.0 2.0; 1.0 3.0 0.0; 2.0 0.0 5.0]
    f = doolittle_lu(A)
    for i in 1:3, j in 1:3
        s = 0.0
        for t in 1:3
            s += f.L[i, t] * f.U[t, j]
        end
        verify_close_DoolittleLu(s, A[i, j], 1e-10)
    end
    b = [1.0, 2.0, 3.0]
    x = lu_solve(f, b)
    for i in 1:3
        res = 0.0
        for j in 1:3
            res += A[i, j] * x[j]
        end
        verify_close_DoolittleLu(res, b[i], 1e-10)
    end
end
