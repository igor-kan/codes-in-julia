using Test
@testset "romberg_jl_d1224_unit" begin
    @test validate_nonempty_Romb24([1.0]) == 1
    res = romberg_quad(exp, 0.0, 1.0, 6)
    verify_close_Romb24(res.estimate, exp(1.0) - 1.0, 1e-11)
end
