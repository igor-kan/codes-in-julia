using Test
@testset "jacobi_eigenvalue_jl_d69_props" begin
    @test sum(parallel_norms_JacobiEig([[1.0, 2.0], [3.0]])) == 14.0
    A = [5.0 2.0 0.0; 2.0 4.0 1.0; 0.0 1.0 3.0]
    r = jacobi_eigen(A, JacobiConfigD69(1e-12, 150))
    verify_close_JacobiEig(sum(r.values), 12.0, 1e-8)
    for (idx, lam) in enumerate(r.values)
        v = r.vectors[:, idx]
        verify_close_JacobiEig(maximum(abs.(A * v .- lam .* v)), 0.0, 1e-7)
    end
    @test length(r.values) == 3
end
