t0 = time_ns()
sink = 0.0
for _ in 1:100
    ed = WeightedEdge[WeightedEdge(1, 2, 3), WeightedEdge(2, 3, 1), WeightedEdge(1, 3, 2)]; sink += Float64(kruskal_mst(3, ed).weight)
end
ms = (time_ns() - t0) / 1e6
println("kruskal_mst_dsu_jl_d64 ms=", ms, " sink=", sink)
