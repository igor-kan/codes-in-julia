using Test
@testset "welford_jl_d1224_props" begin
    @test sum(parallel_norms_Welf24([[1.0, 2.0], [3.0]])) == 14.0
    m = welford_moments([2.0, 4.0, 4.0, 4.0, 6.0])
    verify_close_Welf24(m.mean, 4.0, 1e-12)
    verify_close_Welf24(m.svar, 2.0, 1e-12)
end
