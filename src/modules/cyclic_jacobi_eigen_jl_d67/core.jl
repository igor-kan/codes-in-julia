function jacobi_eigen(A::Matrix{Float64}, cfg::JacobiEigenJ67)
    n = size(A, 1)
    size(A, 2) == n || throw(JacobiEigenError(:shape, "matrix must be square"))
    a = copy(A)
    v = zeros(Float64, n, n)
    for i in 1:n
        v[i, i] = 1.0
    end
    for _ in 1:cfg.sweeps
        off = 0.0
        for p in 1:n, q in (p + 1):n
            off += a[p, q]^2
        end
        off < cfg.tol && break
        for p in 1:(n - 1), q in (p + 1):n
            apq = a[p, q]
            abs(apq) < 1e-15 && continue
            theta = (a[q, q] - a[p, p]) / (2.0 * apq)
            if theta >= 0.0
                t = 1.0 / (theta + sqrt(theta^2 + 1.0))
            else
                t = -1.0 / (-theta + sqrt(theta^2 + 1.0))
            end
            c = 1.0 / sqrt(t^2 + 1.0)
            s = t * c
            for k in 1:n
                akp = a[k, p]
                akq = a[k, q]
                a[k, p] = c * akp - s * akq
                a[k, q] = s * akp + c * akq
            end
            for k in 1:n
                apk = a[p, k]
                aqk = a[q, k]
                a[p, k] = c * apk - s * aqk
                a[q, k] = s * apk + c * aqk
            end
            for k in 1:n
                vkp = v[k, p]
                vkq = v[k, q]
                v[k, p] = c * vkp - s * vkq
                v[k, q] = s * vkp + c * vkq
            end
        end
    end
    vals = [a[i, i] for i in 1:n]
    return vals, v
end
