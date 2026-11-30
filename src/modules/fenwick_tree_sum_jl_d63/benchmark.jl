t0 = time_ns()
sink = 0.0
for _ in 1:100
    ft = fenwick_build(Int64[1, 1, 1, 1, 1]); sink += Float64(fenwick_range_sum(ft, 1, 5))
end
ms = (time_ns() - t0) / 1e6
println("fenwick_tree_sum_jl_d63 ms=", ms, " sink=", sink)
