t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += Float64(length(catmull_rom_sample([(0.0, 0.0), (1.0, 1.0), (2.0, 0.0)], 8)))
end
ms = (time_ns() - t0) / 1e6
println("catmull_rom_spline_jl_d62 ms=", ms, " sink=", sink)
