using Test
@testset "welford_jl_d1224_unit" begin
    @test validate_nonempty_Welf24([1.0]) == 1
    m = welford_moments(1e9 .+ [4.0, 7.0, 13.0, 16.0])
    verify_close_Welf24(m.mean, 1e9 + 10.0, 1e-5)
    verify_close_Welf24(m.svar, 30.0, 1e-7)
end
