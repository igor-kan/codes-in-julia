t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += neville_interp([0.0, 1.0, 2.0], [0.0, 1.0, 4.0], 0.75)
end
ms = (time_ns() - t0) / 1e6
println("neville_interpolation_jl_d70 ms=", ms, " sink=", sink)
