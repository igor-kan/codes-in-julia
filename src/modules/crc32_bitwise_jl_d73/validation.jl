function validate_nonempty_Crc32Bit(xs::AbstractArray)
    if isempty(xs)
        throw(Crc32BitError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
