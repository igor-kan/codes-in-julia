function validate_nonempty_Kaczmarz(xs::AbstractArray)
    if isempty(xs)
        throw(KaczmarzError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
