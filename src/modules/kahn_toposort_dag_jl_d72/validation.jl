function validate_nonempty_KahnTopo(xs::AbstractArray)
    if isempty(xs)
        throw(KahnTopoError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
