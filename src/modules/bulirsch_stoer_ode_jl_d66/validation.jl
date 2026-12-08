function validate_nonempty_BulirschStoer(xs::AbstractArray)
    if isempty(xs)
        throw(BulirschStoerError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
