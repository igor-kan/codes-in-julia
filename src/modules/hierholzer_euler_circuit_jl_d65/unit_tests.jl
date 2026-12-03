using Test
@testset "hierholzer_euler_circuit_jl_d65_unit" begin
    @test validate_nonempty_Hierholzer([1.0]) == 1
    edges = Tuple{Int, Int}[(1, 2), (2, 3), (3, 4), (4, 1)]
    res = euler_circuit(4, edges)
    @test res.valid
    @test length(res.circuit) == 5
    @test res.circuit[1] == res.circuit[end]
end
