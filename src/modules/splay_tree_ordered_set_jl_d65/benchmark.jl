t0 = time_ns()
sink = 0.0
for _ in 1:100
    sp = splay_tree_new(); for k in 1:20; splay_insert!(sp, Int64(mod(k * 7, 23))); end; sink += Float64(sp.count)
end
ms = (time_ns() - t0) / 1e6
println("splay_tree_ordered_set_jl_d65 ms=", ms, " sink=", sink)
