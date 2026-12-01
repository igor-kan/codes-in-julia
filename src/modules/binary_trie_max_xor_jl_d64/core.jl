function bit_trie_new(bits::Int = 62)
    bits >= 1 || throw(ArgumentError("bits must be positive"))
    return BitTrie([BitTrieNode([0, 0])], bits)
end

function bit_trie_insert!(trie::BitTrie, value::Int64)
    node = 1
    for shift in (trie.bits - 1):-1:0
        bit = Int((value >> shift) & 1) + 1
        nxt = trie.nodes[node].child[bit]
        if nxt == 0
            push!(trie.nodes, BitTrieNode([0, 0]))
            nxt = length(trie.nodes)
            trie.nodes[node].child[bit] = nxt
        end
        node = nxt
    end
    return trie
end

function bit_trie_max_xor(trie::BitTrie, value::Int64)
    node = 1
    total = Int64(0)
    for shift in (trie.bits - 1):-1:0
        bit = Int((value >> shift) & 1)
        want = bit == 0 ? 2 : 1
        nxt = trie.nodes[node].child[want]
        if nxt == 0
            nxt = trie.nodes[node].child[3 - want]
        end
        nxt == 0 && return total
        if nxt == trie.nodes[node].child[want]
            total |= (Int64(1) << shift)
        end
        node = nxt
    end
    return total
end

function max_xor_pair(values::Vector{Int64}; bits::Int = 62)
    trie = bit_trie_new(bits)
    best = Int64(0)
    for v in values
        if length(trie.nodes) > 1
            best = max(best, bit_trie_max_xor(trie, v))
        end
        bit_trie_insert!(trie, v)
    end
    return best
end
