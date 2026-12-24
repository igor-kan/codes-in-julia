using Test
@testset "simpson_jl_d1224_unit" begin
    @test validate_nonempty_Simp24([1.0]) == 1
    r = simpson_quad(x -> x^3, 0.0, 2.0, 4)
    verify_close_Simp24(r.integral, 4.0, 1e-12)
end
