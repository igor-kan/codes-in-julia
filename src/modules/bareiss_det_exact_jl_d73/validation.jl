function validate_nonempty_BareissDet(xs::AbstractArray)
    if isempty(xs)
        throw(BareissDetError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
