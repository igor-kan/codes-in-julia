using Test
@testset "catmull_rom_spline_jl_d62_unit" begin
    @test validate_nonempty_Catmull([1.0]) == 1
    pts = [(0.0, 0.0), (1.0, 1.0), (2.0, 0.0)]
    curve = catmull_rom_sample(pts, 8)
    verify_close_Catmull(Float64(length(curve)), 17.0, 0.0)
    @test curve[1] == pts[1]
    @test curve[end] == pts[end]
end
