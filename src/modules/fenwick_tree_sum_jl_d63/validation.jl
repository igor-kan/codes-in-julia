function validate_nonempty_Fenwick(xs::AbstractArray)
    if isempty(xs)
        throw(FenwickError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
