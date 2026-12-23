t0 = time_ns()
sink = 0.0
for _ in 1:100
    a = [2.0 1.0; 1.0 3.0; 0.0 1.0]
    sink += householder_qr(a).r[1, 1]
end
ms = (time_ns() - t0) / 1e6
println("qr_householder_jl_d1223 ms=", ms, " sink=", sink)
