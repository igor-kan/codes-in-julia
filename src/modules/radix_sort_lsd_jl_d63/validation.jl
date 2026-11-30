function validate_nonempty_Radix(xs::AbstractArray)
    if isempty(xs)
        throw(RadixError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
