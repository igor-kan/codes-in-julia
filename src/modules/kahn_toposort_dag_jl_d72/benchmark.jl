t0 = time_ns()
sink = 0.0
for _ in 1:100
    r = kahn_toposort(4, [(1, 2), (1, 3), (2, 4), (3, 4)]); sink += Float64(length(r.order))
end
ms = (time_ns() - t0) / 1e6
println("kahn_toposort_dag_jl_d72 ms=", ms, " sink=", sink)
