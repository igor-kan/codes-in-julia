function validate_nonempty_LdltSym(xs::AbstractArray)
    if isempty(xs)
        throw(LdltSymError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
