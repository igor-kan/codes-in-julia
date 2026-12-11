function off_diagonal_norm(A::Matrix{Float64})
    n = size(A, 1)
    s = 0.0
    for i in 1:n, j in 1:n
        if i != j
            s += A[i, j]^2
        end
    end
    return sqrt(s)
end

function jacobi_eigen(A0::Matrix{Float64}, cfg::JacobiConfigD69)
    n = size(A0, 1)
    size(A0, 2) == n || throw(JacobiEigError(:shape, "matrix must be square"))
    A = copy(A0)
    V = zeros(Float64, n, n)
    for i in 1:n
        V[i, i] = 1.0
    end
    for sweep in 1:cfg.max_sweeps
        off_diagonal_norm(A) < cfg.tol && return JacobiEigResultD69([A[i, i] for i in 1:n], V, sweep - 1)
        for p in 1:(n - 1), q in (p + 1):n
            apq = A[p, q]
            abs(apq) < 1e-18 && continue
            theta = (A[q, q] - A[p, p]) / (2.0 * apq)
            t = copysign(1.0, theta) / (abs(theta) + sqrt(theta^2 + 1.0))
            c = 1.0 / sqrt(t^2 + 1.0)
            s = t * c
            for k in 1:n
                akp = A[k, p]
                akq = A[k, q]
                A[k, p] = c * akp - s * akq
                A[k, q] = s * akp + c * akq
            end
            for k in 1:n
                apk = A[p, k]
                aqk = A[q, k]
                A[p, k] = c * apk - s * aqk
                A[q, k] = s * apk + c * aqk
            end
            for k in 1:n
                vkp = V[k, p]
                vkq = V[k, q]
                V[k, p] = c * vkp - s * vkq
                V[k, q] = s * vkp + c * vkq
            end
        end
    end
    return JacobiEigResultD69([A[i, i] for i in 1:n], V, cfg.max_sweeps)
end
