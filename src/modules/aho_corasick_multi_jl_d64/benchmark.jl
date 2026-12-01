t0 = time_ns()
sink = 0.0
for _ in 1:100
    acb = ac_new(); ac_add!(acb, "ab"); ac_add!(acb, "bc"); sink += Float64(length(ac_search(acb, "abcabc")))
end
ms = (time_ns() - t0) / 1e6
println("aho_corasick_multi_jl_d64 ms=", ms, " sink=", sink)
