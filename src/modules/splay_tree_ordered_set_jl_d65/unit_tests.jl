using Test
@testset "splay_tree_ordered_set_jl_d65_unit" begin
    @test validate_nonempty_SplaySeq([1.0]) == 1
    tree = splay_tree_new()
    for v in Int64[5, 1, 9, 3, 7]
        @test splay_insert!(tree, v)
    end
    @test splay_contains(tree, 9)
    @test !splay_contains(tree, 4)
    @test splay_inorder(tree) == Int64[1, 3, 5, 7, 9]
    verify_close_SplaySeq(Float64(tree.count), 5.0, 0.0)
end
