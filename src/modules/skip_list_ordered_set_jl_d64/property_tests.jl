using Test
@testset "skip_list_ordered_set_jl_d64_props" begin
    @test sum(parallel_norms_SkipList([[1.0, 2.0], [3.0]])) == 14.0
    set2 = skip_list_new(4)
    @test !skip_delete!(set2, 1)
    @test skip_insert!(set2, 2)
    @test !skip_insert!(set2, 2)
    @test skip_delete!(set2, 2)
    @test isempty(skip_to_vector(set2))
    @test set2.count == 0
end
