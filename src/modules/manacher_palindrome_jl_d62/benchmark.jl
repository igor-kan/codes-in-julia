t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += Float64(manacher("forgeeksskeegfor").maxlen)
end
ms = (time_ns() - t0) / 1e6
println("manacher_palindrome_jl_d62 ms=", ms, " sink=", sink)
