function validate_nonempty_Sturm(xs::AbstractArray)
    if isempty(xs)
        throw(SturmError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
