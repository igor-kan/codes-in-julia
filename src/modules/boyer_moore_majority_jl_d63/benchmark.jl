t0 = time_ns()
sink = 0.0
for _ in 1:100
    r = majority_vote(Int64[1, 1, 2, 1, 3, 1]); sink += Float64(r.count)
end
ms = (time_ns() - t0) / 1e6
println("boyer_moore_majority_jl_d63 ms=", ms, " sink=", sink)
