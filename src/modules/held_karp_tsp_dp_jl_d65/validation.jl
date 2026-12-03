function validate_nonempty_HeldKarp(xs::AbstractArray)
    if isempty(xs)
        throw(HeldKarpError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
