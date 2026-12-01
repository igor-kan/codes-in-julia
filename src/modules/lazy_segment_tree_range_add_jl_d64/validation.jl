function validate_nonempty_LazySeg(xs::AbstractArray)
    if isempty(xs)
        throw(LazySegError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
