function validate_nonempty_Chol24(xs::AbstractArray)
    if isempty(xs)
        throw(Chol24Error(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
