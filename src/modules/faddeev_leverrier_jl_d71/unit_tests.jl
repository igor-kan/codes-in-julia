using Test
@testset "faddeev_leverrier_jl_d71_unit" begin
    @test validate_nonempty_Faddeev([1.0]) == 1
    c = charpoly_coeffs([2.0 0.0; 0.0 3.0])
    verify_close_Faddeev(c[1], 1.0, 1e-12)
    verify_close_Faddeev(c[2], -5.0, 1e-12)
    verify_close_Faddeev(c[3], 6.0, 1e-12)
    verify_close_Faddeev(charpoly_eval(c, 2.0), 0.0, 1e-12)
    verify_close_Faddeev(charpoly_eval(c, 3.0), 0.0, 1e-12)
    @test length(c) == 3
end
