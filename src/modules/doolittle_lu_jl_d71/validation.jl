function validate_nonempty_DoolittleLu(xs::AbstractArray)
    if isempty(xs)
        throw(DoolittleLuError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
