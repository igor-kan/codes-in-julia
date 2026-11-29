function validate_nonempty_Catmull(xs::AbstractArray)
    if isempty(xs)
        throw(CatmullError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
