using Test
@testset "radix_heap_monotone_jl_d73_props" begin
    @test sum(parallel_norms_RadixHeap([[1.0, 2.0], [3.0]])) == 14.0
    h = radix_heap_new()
    values = [100, 3, 77, 3, 15, 250, 0, 64, 128, 31]
    for (i, v) in enumerate(values)
        radix_heap_push(h, v, i)
    end
    prev = -1
    seen = Int[]
    while h.count > 0
        k, _ = radix_heap_pop(h)
        @test k >= prev
        prev = k
        push!(seen, k)
    end
    @test length(seen) == length(values)
    sorted = sort(values)
    for i in eachindex(seen)
        verify_close_RadixHeap(Float64(seen[i]), Float64(sorted[i]), 0.0)
    end
end
