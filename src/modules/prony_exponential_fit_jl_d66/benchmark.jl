t0 = time_ns()
sink = 0.0
for _ in 1:100
    m = prony_fit([1.0, 2.0, 4.0, 8.0], 1); sink += maximum(abs.(prony_samples(m, 4)))
end
ms = (time_ns() - t0) / 1e6
println("prony_exponential_fit_jl_d66 ms=", ms, " sink=", sink)
