using Test
@testset "cyclic_jacobi_eigen_jl_d67_props" begin
    @test sum(parallel_norms_JacobiEigen([[1.0, 2.0], [3.0]])) == 14.0
    A = [4.0 2.0 0.0; 2.0 3.0 1.0; 0.0 1.0 5.0]
    vals, v = jacobi_eigen(A, JacobiEigenJ67(100, 1e-14))
    verify_close_JacobiEigen(sum(vals), 12.0, 1e-9)
    D = transpose(v) * A * v
    off = sqrt(sum(D[i, j]^2 for i in 1:3 for j in 1:3 if i != j))
    verify_close_JacobiEigen(off, 0.0, 1e-8)
    vtv = transpose(v) * v
    offv = sqrt(sum(vtv[i, j]^2 for i in 1:3 for j in 1:3 if i != j))
    verify_close_JacobiEigen(offv, 0.0, 1e-9)
end
