function validate_nonempty_SkipList(xs::AbstractArray)
    if isempty(xs)
        throw(SkipListError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
