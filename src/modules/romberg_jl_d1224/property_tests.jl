using Test
@testset "romberg_jl_d1224_props" begin
    @test sum(parallel_norms_Romb24([[1.0, 2.0], [3.0]])) == 14.0
    res = romberg_quad(x -> x^5, 0.0, 2.0, 5)
    verify_close_Romb24(res.estimate, 64.0 / 6.0, 1e-11)
end
