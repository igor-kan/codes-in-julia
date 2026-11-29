function validate_nonempty_Manacher(xs::AbstractArray)
    if isempty(xs)
        throw(ManacherError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
