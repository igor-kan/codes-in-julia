using Test
@testset "kahn_toposort_dag_jl_d72_props" begin
    @test sum(parallel_norms_KahnTopo([[1.0, 2.0], [3.0]])) == 14.0
    dags = [
        (4, [(1, 2), (1, 3), (2, 4), (3, 4)]),
        (5, [(1, 2), (2, 3), (1, 4), (4, 5), (3, 5)]),
        (3, [(2, 3)]),
    ]
    for (n, edges) in dags
        res = kahn_toposort(n, edges)
        @test res.acyclic
        @test length(res.order) == n
        pos = Dict(v => i for (i, v) in enumerate(res.order))
        for (u, v) in edges
            verify_close_KahnTopo(pos[u] < pos[v] ? 0.0 : 1.0, 0.0, 1e-12)
        end
    end
    for u in 1:5
        for v in 1:5
            u == v && continue
            r = kahn_toposort(3, [(1, 2), (2, 3), (3, 1)])
            verify_close_KahnTopo(Float64(length(r.order)), 0.0, 1e-12)
        end
    end
end
