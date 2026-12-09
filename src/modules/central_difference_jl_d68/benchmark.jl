t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += central_derivative(x -> sin(x), 0.0, CentralDifferenceConfigD68(1e-5))
end
ms = (time_ns() - t0) / 1e6
println("central_difference_jl_d68 ms=", ms, " sink=", sink)
