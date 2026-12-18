function validate_nonempty_Faddeev(xs::AbstractArray)
    if isempty(xs)
        throw(FaddeevError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
