function bareiss_det(A::Matrix{Float64})
    n, m = size(A)
    n == m || throw(BareissDetError(:shape, "matrix must be square"))
    n >= 1 || throw(BareissDetError(:size, "matrix must be non-empty"))
    M = copy(A)
    sign = 1.0
    prev = 1.0
    pivots = 0
    for k in 1:(n - 1)
        pivot = k
        best = abs(M[k, k])
        for r in (k + 1):n
            v = abs(M[r, k])
            if v > best
                best = v
                pivot = r
            end
        end
        best > 1e-14 || return DetResultD73(0.0, pivots)
        if pivot != k
            for j in 1:n
                M[k, j], M[pivot, j] = M[pivot, j], M[k, j]
            end
            sign = -sign
        end
        p = M[k, k]
        for i in (k + 1):n
            for j in (k + 1):n
                M[i, j] = (M[i, j] * p - M[i, k] * M[k, j]) / prev
            end
        end
        for i in (k + 1):n
            M[i, k] = 0.0
        end
        prev = p
        pivots += 1
    end
    return DetResultD73(sign * M[n, n], pivots + 1)
end
