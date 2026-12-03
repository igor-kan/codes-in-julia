function validate_nonempty_Gmres(xs::AbstractArray)
    if isempty(xs)
        throw(GmresError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
