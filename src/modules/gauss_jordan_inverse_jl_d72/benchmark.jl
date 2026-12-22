t0 = time_ns()
sink = 0.0
for _ in 1:100
    res = gauss_jordan_inverse([4.0 1.0; 1.0 3.0]); sink += res.inverse[1, 1]
end
ms = (time_ns() - t0) / 1e6
println("gauss_jordan_inverse_jl_d72 ms=", ms, " sink=", sink)
