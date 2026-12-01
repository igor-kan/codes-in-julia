using Test
@testset "binary_trie_max_xor_jl_d64_props" begin
    @test sum(parallel_norms_BitTrie([[1.0, 2.0], [3.0]])) == 14.0
    @test max_xor_pair(Int64[7]; bits = 8) == 0
    @test max_xor_pair(Int64[0, 0, 0]; bits = 8) == 0
    @test max_xor_pair(Int64[1, 2, 4, 8]; bits = 8) == 12
    single = bit_trie_new(8)
    bit_trie_insert!(single, Int64(255))
    @test bit_trie_max_xor(single, Int64(0)) == 255
    @test bit_trie_max_xor(single, Int64(255)) == 0
end
