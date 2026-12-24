using Test
@testset "newton_poly_jl_d1224_unit" begin
    @test validate_nonempty_NewtP24([1.0]) == 1
    r = newton_poly([1.0, 0.0, -2.0], 1.5)
    verify_close_NewtP24(r.root, sqrt(2.0), 1e-10)
end
