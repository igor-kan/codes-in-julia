function validate_nonempty_NwAlign(xs::AbstractArray)
    if isempty(xs)
        throw(NwAlignError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
