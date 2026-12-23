function validate_nonempty_HouseQR(xs::AbstractArray)
    if isempty(xs)
        throw(HouseQRError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
