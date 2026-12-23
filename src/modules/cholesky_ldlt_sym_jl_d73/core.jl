function ldlt_factor(A::Matrix{Float64})
    n, m = size(A)
    n == m || throw(LdltSymError(:shape, "matrix must be square"))
    n >= 1 || throw(LdltSymError(:size, "matrix must be non-empty"))
    L = Matrix{Float64}(I, n, n)
    D = zeros(Float64, n)
    for j in 1:n
        s = A[j, j]
        for k in 1:(j - 1)
            s -= L[j, k]^2 * D[k]
        end
        abs(s) > 1e-14 || throw(LdltSymError(:singular, "matrix is not positive definite"))
        D[j] = s
        for i in (j + 1):n
            t = A[i, j]
            for k in 1:(j - 1)
                t -= L[i, k] * D[k] * L[j, k]
            end
            L[i, j] = t / D[j]
        end
    end
    return LdltFactD73(L, D)
end

function ldlt_solve(A::Matrix{Float64}, b::Vector{Float64})
    f = ldlt_factor(A)
    n = length(b)
    length(b) == size(A, 1) || throw(LdltSymError(:shape, "rhs length mismatch"))
    y = zeros(Float64, n)
    for i in 1:n
        s = b[i]
        for k in 1:(i - 1)
            s -= f.l[i, k] * y[k]
        end
        y[i] = s
    end
    z = zeros(Float64, n)
    for i in 1:n
        z[i] = y[i] / f.d[i]
    end
    x = zeros(Float64, n)
    for i in n:-1:1
        s = z[i]
        for k in (i + 1):n
            s -= f.l[k, i] * x[k]
        end
        x[i] = s
    end
    return x
end
