t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += cholesky_ll([9.0 3.0; 3.0 5.0]).l[2, 2]
end
ms = (time_ns() - t0) / 1e6
println("cholesky_jl_d1224 ms=", ms, " sink=", sink)
