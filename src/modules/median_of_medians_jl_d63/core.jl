function mom_partition!(a::Vector{Int64}, lo::Int, hi::Int, pivot::Int64)
    i = lo
    while i <= hi
        if a[i] < pivot
            a[lo], a[i] = a[i], a[lo]
            lo += 1
            i += 1
        elseif a[i] > pivot
            a[i], a[hi] = a[hi], a[i]
            hi -= 1
        else
            i += 1
        end
    end
    return (lo, hi)
end

function mom_select_pivot(a::Vector{Int64}, lo::Int, hi::Int)
    n = hi - lo + 1
    if n <= 5
        sub = sort(a[lo:hi])
        return sub[cld(n, 2)]
    end
    medians = Int64[]
    i = lo
    while i <= hi
        j = min(i + 4, hi)
        sub = sort(a[i:j])
        push!(medians, sub[cld(length(sub), 2)])
        i = j + 1
    end
    return mom_select_pivot(medians, 1, length(medians))
end

function median_of_medians(values::Vector{Int64}, k::Int)
    1 <= k <= length(values) || throw(ArgumentError("k out of range"))
    a = copy(values)
    lo, hi = 1, length(a)
    while lo < hi
        pivot = mom_select_pivot(a, lo, hi)
        l, r = mom_partition!(a, lo, hi, pivot)
        if k < l
            hi = l - 1
        elseif k > r
            lo = r + 1
        else
            return SelectionResult(pivot, length(values))
        end
    end
    return SelectionResult(a[lo], length(values))
end
