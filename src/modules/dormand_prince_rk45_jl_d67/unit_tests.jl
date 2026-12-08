using Test
@testset "dormand_prince_rk45_jl_d67_unit" begin
    @test validate_nonempty_DormandPrince([1.0]) == 1
    yf = dp45_integrate((t, y) -> y, 0.0, 1.0, 1.0, 1e-9)
    verify_close_DormandPrince(yf, exp(1.0), 1e-6)
    lin = dp45_integrate((t, y) -> 2.0 * t, 0.0, 1.0, 0.0, 1e-10)
    verify_close_DormandPrince(lin, 1.0, 1e-8)
end
