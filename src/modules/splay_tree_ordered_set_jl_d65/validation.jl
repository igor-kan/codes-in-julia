function validate_nonempty_SplaySeq(xs::AbstractArray)
    if isempty(xs)
        throw(SplaySeqError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
