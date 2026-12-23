t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += gauss_hermite3(x -> 1.0 + x^2)
end
ms = (time_ns() - t0) / 1e6
println("gauss_hermite_quad_jl_d73 ms=", ms, " sink=", sink)
