t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += Float64(crc32_string("benchmark").crc)
end
ms = (time_ns() - t0) / 1e6
println("crc32_bitwise_jl_d73 ms=", ms, " sink=", sink)
