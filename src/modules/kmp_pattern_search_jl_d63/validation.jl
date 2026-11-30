function validate_nonempty_Kmp(xs::AbstractArray)
    if isempty(xs)
        throw(KmpError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
