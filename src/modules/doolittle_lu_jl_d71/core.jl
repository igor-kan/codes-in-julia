function doolittle_lu(A::Matrix{Float64})
    n, m = size(A)
    n == m || throw(DoolittleLuError(:shape, "matrix must be square"))
    n >= 1 || throw(DoolittleLuError(:size, "matrix must be non-empty"))
    L = Matrix{Float64}(I, n, n)
    U = zeros(Float64, n, n)
    for k in 1:n
        for j in k:n
            s = 0.0
            for t in 1:(k - 1)
                s += L[k, t] * U[t, j]
            end
            U[k, j] = A[k, j] - s
        end
        abs(U[k, k]) > 1e-14 || throw(DoolittleLuError(:singular, "zero pivot encountered"))
        for i in (k + 1):n
            s = 0.0
            for t in 1:(k - 1)
                s += L[i, t] * U[t, k]
            end
            L[i, k] = (A[i, k] - s) / U[k, k]
        end
    end
    return LuFactorsD71(L, U)
end

function lu_solve(f::LuFactorsD71, b::Vector{Float64})
    n = size(f.L, 1)
    length(b) == n || throw(DoolittleLuError(:shape, "rhs length mismatch"))
    y = zeros(Float64, n)
    for i in 1:n
        s = b[i]
        for j in 1:(i - 1)
            s -= f.L[i, j] * y[j]
        end
        y[i] = s
    end
    x = zeros(Float64, n)
    for i in n:-1:1
        s = y[i]
        for j in (i + 1):n
            s -= f.U[i, j] * x[j]
        end
        x[i] = s / f.U[i, i]
    end
    return x
end
