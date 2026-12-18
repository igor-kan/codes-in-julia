t0 = time_ns()
sink = 0.0
for _ in 1:100
    res = givens_qr([3.0 1.0; 4.0 2.0]); sink += res.R[1, 1]
end
ms = (time_ns() - t0) / 1e6
println("givens_qr_jl_d71 ms=", ms, " sink=", sink)
