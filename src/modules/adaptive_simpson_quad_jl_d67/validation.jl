function validate_nonempty_AdaptiveSimpson(xs::AbstractArray)
    if isempty(xs)
        throw(AdaptiveSimpsonError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
