t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += newton_poly([1.0, 0.0, -9.0], 2.0).root
end
ms = (time_ns() - t0) / 1e6
println("newton_poly_jl_d1224 ms=", ms, " sink=", sink)
