t0 = time_ns()
sink = 0.0
for _ in 1:100
    r = kmp_search("abababababab", "abab"); sink += Float64(length(r.positions))
end
ms = (time_ns() - t0) / 1e6
println("kmp_pattern_search_jl_d63 ms=", ms, " sink=", sink)
