function validate_nonempty_GivensQr(xs::AbstractArray)
    if isempty(xs)
        throw(GivensQrError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
