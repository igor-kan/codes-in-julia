t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += brent_root(x -> x^2 - 2.0, 0.0, 2.0, BrentConfigD69(1e-8, 60))
end
ms = (time_ns() - t0) / 1e6
println("brent_root_jl_d69 ms=", ms, " sink=", sink)
