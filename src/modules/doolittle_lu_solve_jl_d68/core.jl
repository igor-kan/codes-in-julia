function lu_decompose(A::Matrix{Float64})
    n = size(A, 1)
    size(A, 2) == n || throw(DoolittleLUError(:shape, "matrix must be square"))
    lu = copy(A)
    perm = collect(1:n)
    sign = 1
    for k in 1:(n - 1)
        piv = k
        maxval = abs(lu[k, k])
        for i in (k + 1):n
            if abs(lu[i, k]) > maxval
                maxval = abs(lu[i, k])
                piv = i
            end
        end
        maxval < 1e-15 && throw(DoolittleLUError(:singular, "matrix is singular"))
        if piv != k
            lu[[k, piv], :] = lu[[piv, k], :]
            perm[k], perm[piv] = perm[piv], perm[k]
            sign = -sign
        end
        for i in (k + 1):n
            lu[i, k] /= lu[k, k]
            for j in (k + 1):n
                lu[i, j] -= lu[i, k] * lu[k, j]
            end
        end
    end
    return LuFactorizationD68(n, lu, perm, sign)
end

function lu_solve(fac::LuFactorizationD68, b::Vector{Float64})
    n = fac.n
    length(b) == n || throw(DoolittleLUError(:shape, "right-hand side length mismatch"))
    y = zeros(Float64, n)
    for i in 1:n
        s = b[fac.perm[i]]
        for j in 1:(i - 1)
            s -= fac.lu[i, j] * y[j]
        end
        y[i] = s
    end
    x = zeros(Float64, n)
    for i in n:-1:1
        s = y[i]
        for j in (i + 1):n
            s -= fac.lu[i, j] * x[j]
        end
        x[i] = s / fac.lu[i, i]
    end
    return x
end
