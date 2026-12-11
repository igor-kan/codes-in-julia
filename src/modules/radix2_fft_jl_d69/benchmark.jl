t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += fft_radix2([1.0, 2.0, 3.0, 4.0]).re[1]
end
ms = (time_ns() - t0) / 1e6
println("radix2_fft_jl_d69 ms=", ms, " sink=", sink)
