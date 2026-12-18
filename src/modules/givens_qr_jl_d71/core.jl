function givens_qr(A::Matrix{Float64})
    m, n = size(A)
    m >= 1 && n >= 1 || throw(GivensQrError(:size, "matrix must be non-empty"))
    R = copy(A)
    Q = Matrix{Float64}(I, m, m)
    for j in 1:min(m, n)
        for i in m:-1:(j + 1)
            a = R[i - 1, j]
            b = R[i, j]
            r = hypot(a, b)
            r == 0.0 && continue
            c = a / r
            s = b / r
            for k in j:n
                t = c * R[i - 1, k] + s * R[i, k]
                R[i, k] = -s * R[i - 1, k] + c * R[i, k]
                R[i - 1, k] = t
            end
            for k in 1:m
                t = c * Q[k, i - 1] + s * Q[k, i]
                Q[k, i] = -s * Q[k, i - 1] + c * Q[k, i]
                Q[k, i - 1] = t
            end
            R[i, j] = 0.0
        end
    end
    return GivensQrResultD71(Q, R)
end
