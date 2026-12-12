function validate_nonempty_Neville(xs::AbstractArray)
    if isempty(xs)
        throw(NevilleError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
