using Test
@testset "cholesky_ldlt_sym_jl_d73_props" begin
    @test sum(parallel_norms_LdltSym([[1.0, 2.0], [3.0]])) == 14.0
    for A in ([6.0 2.0; 2.0 4.0], [9.0 3.0 0.0; 3.0 5.0 1.0; 0.0 1.0 4.0])
        f = ldlt_factor(A)
        D = Diagonal(f.d)
        recon = f.l * D * transpose(f.l)
        for i in axes(A, 1), j in axes(A, 2)
            verify_close_LdltSym(recon[i, j], A[i, j], 1e-10)
        end
        b = [1.0 for _ in axes(A, 1)]
        x = ldlt_solve(A, b)
        r = A * x .- b
        for v in r
            verify_close_LdltSym(v, 0.0, 1e-9)
        end
    end
end
