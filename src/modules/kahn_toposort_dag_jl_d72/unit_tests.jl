using Test
@testset "kahn_toposort_dag_jl_d72_unit" begin
    @test validate_nonempty_KahnTopo([1.0]) == 1
    res = kahn_toposort(4, [(1, 2), (1, 3), (2, 4), (3, 4)])
    @test res.acyclic
    @test length(res.order) == 4
    pos = Dict(v => i for (i, v) in enumerate(res.order))
    @test pos[1] < pos[2] && pos[2] < pos[4]
    cyc = kahn_toposort(3, [(1, 2), (2, 3), (3, 1)])
    @test !cyc.acyclic
    @test_throws KahnTopoError kahn_toposort(2, [(1, 1)])
end
