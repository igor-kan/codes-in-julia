t0 = time_ns()
sink = 0.0
for _ in 1:100
    run = lsd_radix_sort(Int64[mod(k * 7919, 1000) for k in 1:200]); sink += Float64(length(run.sorted))
end
ms = (time_ns() - t0) / 1e6
println("radix_sort_lsd_jl_d63 ms=", ms, " sink=", sink)
