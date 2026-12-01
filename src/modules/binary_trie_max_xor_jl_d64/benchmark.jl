t0 = time_ns()
sink = 0.0
for _ in 1:100
    tr = bit_trie_new(16); for k in 1:50; bit_trie_insert!(tr, Int64(mod(k * 37, 65521))); end; sink += Float64(bit_trie_max_xor(tr, Int64(123)))
end
ms = (time_ns() - t0) / 1e6
println("binary_trie_max_xor_jl_d64 ms=", ms, " sink=", sink)
