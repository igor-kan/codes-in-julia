using Test
@testset "binary_trie_max_xor_jl_d64_unit" begin
    @test validate_nonempty_BitTrie([1.0]) == 1
    trie = bit_trie_new(8)
    bit_trie_insert!(trie, Int64(3))
    bit_trie_insert!(trie, Int64(10))
    bit_trie_insert!(trie, Int64(5))
    verify_close_BitTrie(Float64(bit_trie_max_xor(trie, Int64(3))), 9.0, 0.0)
    @test max_xor_pair(Int64[3, 10, 5, 25, 2, 8]; bits = 8) == 28
end
