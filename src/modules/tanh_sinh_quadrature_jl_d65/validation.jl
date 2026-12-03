function validate_nonempty_TanhSinh(xs::AbstractArray)
    if isempty(xs)
        throw(TanhSinhError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
