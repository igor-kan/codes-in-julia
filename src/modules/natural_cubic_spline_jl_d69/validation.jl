function validate_nonempty_SplineD69(xs::AbstractArray)
    if isempty(xs)
        throw(SplineD69Error(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
