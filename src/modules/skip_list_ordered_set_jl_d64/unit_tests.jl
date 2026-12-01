using Test
@testset "skip_list_ordered_set_jl_d64_unit" begin
    @test validate_nonempty_SkipList([1.0]) == 1
    set = skip_list_new(6)
    for v in Int64[5, 1, 9, 3, 7]
        @test skip_insert!(set, v)
    end
    @test skip_contains(set, 9)
    @test !skip_contains(set, 4)
    @test skip_to_vector(set) == Int64[1, 3, 5, 7, 9]
    verify_close_SkipList(Float64(set.count), 5.0, 0.0)
end
