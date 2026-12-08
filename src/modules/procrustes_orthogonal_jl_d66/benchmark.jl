t0 = time_ns()
sink = 0.0
for _ in 1:100
    X = [1.0 0.0; 0.0 1.0]; Y = [0.0 -1.0; 1.0 0.0]; sink += procrustes_fit(X, Y).residual
end
ms = (time_ns() - t0) / 1e6
println("procrustes_orthogonal_jl_d66 ms=", ms, " sink=", sink)
