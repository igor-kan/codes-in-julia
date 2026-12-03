t0 = time_ns()
sink = 0.0
for _ in 1:100
    mm = HmmModelJ65([1.0, 0.0], [0.5 0.5; 0.5 0.5], [1.0 0.0; 0.0 1.0]); sink += forward_backward(mm, [1, 2, 1]).posterior[1, 1]
end
ms = (time_ns() - t0) / 1e6
println("forward_backward_hmm_jl_d65 ms=", ms, " sink=", sink)
