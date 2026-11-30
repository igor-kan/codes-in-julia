function validate_nonempty_Majority(xs::AbstractArray)
    if isempty(xs)
        throw(MajorityError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
