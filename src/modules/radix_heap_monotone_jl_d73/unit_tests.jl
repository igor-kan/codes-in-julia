using Test
@testset "radix_heap_monotone_jl_d73_unit" begin
    @test validate_nonempty_RadixHeap([1.0]) == 1
    h = radix_heap_new()
    radix_heap_push(h, 5, 50)
    radix_heap_push(h, 1, 10)
    radix_heap_push(h, 9, 90)
    @test radix_heap_pop(h) == (1, 10)
    @test radix_heap_pop(h) == (5, 50)
    @test radix_heap_pop(h) == (9, 90)
    @test h.count == 0
    @test_throws RadixHeapError radix_heap_pop(h)
    @test_throws RadixHeapError radix_heap_push(h, -1, 1)
end
