using Test
@testset "cholesky_jl_d1224_unit" begin
    @test validate_nonempty_Chol24([1.0]) == 1
    a = [4.0 12.0 -16.0; 12.0 37.0 -43.0; -16.0 -43.0 98.0]
    cf = cholesky_ll(a)
    verify_close_Chol24(maximum(abs.(cf.l * cf.l' .- a)), 0.0, 1e-11)
end
