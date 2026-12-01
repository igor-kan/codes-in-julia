t0 = time_ns()
sink = 0.0
for _ in 1:100
    s = skip_list_new(5); for k in 1:20; skip_insert!(s, Int64(mod(k * 7, 23))); end; sink += Float64(s.count)
end
ms = (time_ns() - t0) / 1e6
println("skip_list_ordered_set_jl_d64 ms=", ms, " sink=", sink)
