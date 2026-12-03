using Test
@testset "splay_tree_ordered_set_jl_d65_props" begin
    @test sum(parallel_norms_SplaySeq([[1.0, 2.0], [3.0]])) == 14.0
    tree2 = splay_tree_new()
    @test splay_insert!(tree2, 2)
    @test !splay_insert!(tree2, 2)
    @test splay_inorder(tree2) == Int64[2]
    @test tree2.count == 1
    @test isempty(splay_inorder(splay_tree_new()))
    @test !splay_contains(splay_tree_new(), 42)
end
