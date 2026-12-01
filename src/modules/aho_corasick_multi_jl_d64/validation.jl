function validate_nonempty_AhoCorasick(xs::AbstractArray)
    if isempty(xs)
        throw(AhoCorasickError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
