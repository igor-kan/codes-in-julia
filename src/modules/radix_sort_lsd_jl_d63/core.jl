function lsd_radix_sort(values::Vector{Int64}; bits::Int = 16)
    bits >= 1 || throw(ArgumentError("bits must be positive"))
    vals = copy(values)
    n = length(vals)
    n <= 1 && return RadixRun(vals, 0)
    minv = minimum(vals)
    offset = minv < 0 ? -minv : Int64(0)
    work = Int64[v + offset for v in vals]
    base = Int64(1) << bits
    passes = 0
    maxv = maximum(work)
    shift = 0
    while (maxv >> shift) > 0
        counts = zeros(Int, base)
        for v in work
            counts[Int((v >> shift) & (base - 1)) + 1] += 1
        end
        for i in 2:base
            counts[i] += counts[i - 1]
        end
        out = zeros(Int64, n)
        for i in n:-1:1
            digit = Int((work[i] >> shift) & (base - 1)) + 1
            out[counts[digit]] = work[i]
            counts[digit] -= 1
        end
        work = out
        shift += bits
        passes += 1
    end
    return RadixRun(Int64[v - offset for v in work], passes)
end
