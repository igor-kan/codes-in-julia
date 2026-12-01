t0 = time_ns()
sink = 0.0
for _ in 1:100
    sg = lazy_seg_build(Int64[mod(k, 13) for k in 1:32]); lazy_add!(sg, 3, 20, Int64(4)); sink += Float64(lazy_max(sg, 1, 32))
end
ms = (time_ns() - t0) / 1e6
println("lazy_segment_tree_range_add_jl_d64 ms=", ms, " sink=", sink)
