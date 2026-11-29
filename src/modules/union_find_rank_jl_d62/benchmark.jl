t0 = time_ns()
sink = 0.0
for _ in 1:100
    u = union_find(10); for k in 1:9; union_sets(u, k, k + 1); end; sink += Float64(u.components)
end
ms = (time_ns() - t0) / 1e6
println("union_find_rank_jl_d62 ms=", ms, " sink=", sink)
