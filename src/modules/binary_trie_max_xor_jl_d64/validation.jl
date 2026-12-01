function validate_nonempty_BitTrie(xs::AbstractArray)
    if isempty(xs)
        throw(BitTrieError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
