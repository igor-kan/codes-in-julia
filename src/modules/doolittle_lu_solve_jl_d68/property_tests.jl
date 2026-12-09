using Test
@testset "doolittle_lu_solve_jl_d68_props" begin
    @test sum(parallel_norms_DoolittleLU([[1.0, 2.0], [3.0]])) == 14.0
    B = [0.0 2.0 1.0; 1.0 1.0 1.0; 2.0 1.0 3.0]
    rhs = [3.0, 4.0, 9.0]
    fac = lu_decompose(B)
    soln = lu_solve(fac, rhs)
    verify_close_DoolittleLU(maximum(abs.(B * soln .- rhs)), 0.0, 1e-8)
    rhs2 = [1.0, 0.0, 0.0]
    soln2 = lu_solve(fac, rhs2)
    verify_close_DoolittleLU(maximum(abs.(B * soln2 .- rhs2)), 0.0, 1e-8)
    @test abs(fac.sign) == 1
end
