function validate_nonempty_RadixHeap(xs::AbstractArray)
    if isempty(xs)
        throw(RadixHeapError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
