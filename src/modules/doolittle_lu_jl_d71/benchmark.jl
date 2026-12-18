t0 = time_ns()
sink = 0.0
for _ in 1:100
    f = doolittle_lu([2.0 1.0; 4.0 3.0]); sink += lu_solve(f, [5.0, 11.0])[1]
end
ms = (time_ns() - t0) / 1e6
println("doolittle_lu_jl_d71 ms=", ms, " sink=", sink)
