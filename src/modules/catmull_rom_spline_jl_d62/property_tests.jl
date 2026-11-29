using Test
@testset "catmull_rom_spline_jl_d62_props" begin
    @test sum(parallel_norms_Catmull([[1.0, 2.0], [3.0]])) == 14.0
    line = [(Float64(k), 0.0) for k in 0:4]
    dense = catmull_rom_sample(line, 10)
    verify_close_Catmull(maximum(abs(p[2]) for p in dense), 0.0, 1e-12)
    @test dense[1] == line[1] && dense[end] == line[end]
    @test catmull_rom_sample([(1.0, 2.0)], 4) == [(1.0, 2.0)]
end
