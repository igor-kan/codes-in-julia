function validate_nonempty_Romberg(xs::AbstractArray)
    if isempty(xs)
        throw(RombergError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
