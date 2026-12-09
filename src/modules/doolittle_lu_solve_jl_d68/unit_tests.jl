using Test
@testset "doolittle_lu_solve_jl_d68_unit" begin
    @test validate_nonempty_DoolittleLU([1.0]) == 1
    A = [4.0 3.0; 6.0 3.0]
    b = [10.0, 12.0]
    fac = lu_decompose(A)
    x = lu_solve(fac, b)
    verify_close_DoolittleLU(maximum(abs.(A * x .- b)), 0.0, 1e-9)
    B = [2.0 1.0 0.0; 1.0 3.0 1.0; 0.0 1.0 2.0]
    c = [3.0, 5.0, 4.0]
    verify_close_DoolittleLU(maximum(abs.(B * lu_solve(lu_decompose(B), c) .- c)), 0.0, 1e-9)
end
