t0 = time_ns()
sink = 0.0
for _ in 1:100
    m = Int64[mod(k * 37, 101) for k in 1:50]; sink += Float64(median_of_medians(m, 25).value)
end
ms = (time_ns() - t0) / 1e6
println("median_of_medians_jl_d63 ms=", ms, " sink=", sink)
