t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += Float64(length(convex_hull([HullPoint(cos(a), sin(a)) for a in 0.0:0.1:6.2])))
end
ms = (time_ns() - t0) / 1e6
println("monotone_chain_hull_jl_d62 ms=", ms, " sink=", sink)
