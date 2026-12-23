t0 = time_ns()
sink = 0.0
for _ in 1:100
    h = radix_heap_new(); radix_heap_push(h, 3, 1); radix_heap_push(h, 8, 2); sink += radix_heap_pop(h)[1]
end
ms = (time_ns() - t0) / 1e6
println("radix_heap_monotone_jl_d73 ms=", ms, " sink=", sink)
