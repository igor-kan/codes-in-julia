using Test
@testset "jacobi_eigenvalue_jl_d69_unit" begin
    @test validate_nonempty_JacobiEig([1.0]) == 1
    A = [2.0 1.0; 1.0 2.0]
    r = jacobi_eigen(A, JacobiConfigD69(1e-12, 100))
    vals = sort(r.values)
    verify_close_JacobiEig(vals[1], 1.0, 1e-9)
    verify_close_JacobiEig(vals[2], 3.0, 1e-9)
    B = [4.0 1.0 0.5; 1.0 3.0 0.25; 0.5 0.25 1.0]
    rb = jacobi_eigen(B, JacobiConfigD69(1e-12, 100))
    verify_close_JacobiEig(sum(rb.values), 8.0, 1e-9)
end
