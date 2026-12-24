using Test
@testset "newton_poly_jl_d1224_props" begin
    @test sum(parallel_norms_NewtP24([[1.0, 2.0], [3.0]])) == 14.0
    r = newton_poly([1.0, -6.0, 11.0, -6.0], 2.9)
    verify_close_NewtP24(r.root, 3.0, 1e-9)
end
