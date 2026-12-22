function gauss_jordan_inverse(A::Matrix{Float64})
    n, m = size(A)
    n == m || throw(GaussJordanInvError(:shape, "matrix must be square"))
    n >= 1 || throw(GaussJordanInvError(:size, "matrix must be non-empty"))
    aug = hcat(copy(A), Matrix{Float64}(I, n, n))
    for col in 1:n
        piv = col
        best = abs(aug[col, col])
        for r in (col + 1):n
            v = abs(aug[r, col])
            if v > best
                best = v
                piv = r
            end
        end
        best > 1e-14 || throw(GaussJordanInvError(:singular, "matrix is singular"))
        if piv != col
            for j in 1:(2 * n)
                aug[col, j], aug[piv, j] = aug[piv, j], aug[col, j]
            end
        end
        p = aug[col, col]
        for j in 1:(2 * n)
            aug[col, j] /= p
        end
        for r in 1:n
            r == col && continue
            factor = aug[r, col]
            abs(factor) > 0.0 || continue
            for j in 1:(2 * n)
                aug[r, j] -= factor * aug[col, j]
            end
        end
    end
    inv = aug[:, (n + 1):(2 * n)]
    return GaussJordanResultD72(inv, n)
end
