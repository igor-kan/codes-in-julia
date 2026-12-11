function validate_nonempty_FftD69(xs::AbstractArray)
    if isempty(xs)
        throw(FftD69Error(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
