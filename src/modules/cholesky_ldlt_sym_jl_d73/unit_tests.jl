using Test
@testset "cholesky_ldlt_sym_jl_d73_unit" begin
    @test validate_nonempty_LdltSym([1.0]) == 1
    A = [4.0 1.0; 1.0 3.0]
    f = ldlt_factor(A)
    verify_close_LdltSym(f.d[1], 4.0, 1e-12)
    verify_close_LdltSym(f.d[2], 11.0 / 4.0, 1e-12)
    verify_close_LdltSym(f.l[2, 1], 0.25, 1e-12)
    x = ldlt_solve(A, [9.0, 5.0])
    verify_close_LdltSym(x[1], 2.0, 1e-12)
    verify_close_LdltSym(x[2], 1.0, 1e-12)
    @test_throws LdltSymError ldlt_factor([1.0 2.0; 2.0 1.0])
end
