using Test
@testset "cholesky_jl_d1224_props" begin
    @test sum(parallel_norms_Chol24([[1.0, 2.0], [3.0]])) == 14.0
    a = [9.0 3.0; 3.0 5.0]
    cf = cholesky_ll(a)
    verify_close_Chol24(cf.l[1, 1], 3.0, 1e-12)
    verify_close_Chol24(cf.l[2, 2], 2.0, 1e-12)
end
