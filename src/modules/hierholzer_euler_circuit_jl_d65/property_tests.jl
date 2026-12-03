using Test
@testset "hierholzer_euler_circuit_jl_d65_props" begin
    @test sum(parallel_norms_Hierholzer([[1.0, 2.0], [3.0]])) == 14.0
    @test !euler_circuit(3, Tuple{Int, Int}[(1, 2), (2, 3)]).valid
    tri = euler_circuit(3, Tuple{Int, Int}[(1, 2), (2, 3), (3, 1)])
    @test tri.valid
    @test length(tri.circuit) == 4
    empty_res = euler_circuit(0, Tuple{Int, Int}[])
    @test empty_res.valid
    @test isempty(empty_res.circuit)
end
