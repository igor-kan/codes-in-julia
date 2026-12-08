using Test
@testset "cyclic_jacobi_eigen_jl_d67_unit" begin
    @test validate_nonempty_JacobiEigen([1.0]) == 1
    A = [2.0 1.0; 1.0 2.0]
    vals, v = jacobi_eigen(A, JacobiEigenJ67(50, 1e-12))
    verify_close_JacobiEigen(minimum(abs.(vals .- 1.0)), 0.0, 1e-9)
    verify_close_JacobiEigen(minimum(abs.(vals .- 3.0)), 0.0, 1e-9)
    diag = [1.0 0.0 0.0; 0.0 2.0 0.0; 0.0 0.0 3.0]
    dv, _ = jacobi_eigen(diag, JacobiEigenJ67(30, 1e-12))
    verify_close_JacobiEigen(sum(dv), 6.0, 1e-10)
end
