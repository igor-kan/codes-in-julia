function gmres_solve(A::Matrix{Float64}, b::Vector{Float64}; tol::Float64 = 1e-10, maxiter::Int = size(A, 1))
    n = length(b)
    x = zeros(Float64, n)
    n == 0 && return GmresResultJ65(x, 0, 0.0)
    r = copy(b)
    beta = sqrt(sum(abs2, r))
    beta <= tol && return GmresResultJ65(x, 0, beta)
    m = min(maxiter, n)
    V = zeros(Float64, n, m + 1)
    H = zeros(Float64, m + 1, m)
    cs = zeros(Float64, m)
    sn = zeros(Float64, m)
    g = zeros(Float64, m + 1)
    V[:, 1] = r ./ beta
    g[1] = beta
    for k in 1:m
        w = A * V[:, k]
        for i in 1:k
            H[i, k] = sum(@view(V[:, i]) .* w)
            w .-= H[i, k] .* @view(V[:, i])
        end
        H[k + 1, k] = sqrt(sum(abs2, w))
        if H[k + 1, k] > 1e-14
            V[:, k + 1] = w ./ H[k + 1, k]
        end
        for i in 1:(k - 1)
            t1 = cs[i] * H[i, k] + sn[i] * H[i + 1, k]
            H[i + 1, k] = -sn[i] * H[i, k] + cs[i] * H[i + 1, k]
            H[i, k] = t1
        end
        denom = hypot(H[k, k], H[k + 1, k])
        if denom <= 1e-14
            cs[k] = 1.0
            sn[k] = 0.0
        else
            cs[k] = H[k, k] / denom
            sn[k] = H[k + 1, k] / denom
        end
        H[k, k] = denom
        H[k + 1, k] = 0.0
        g[k + 1] = -sn[k] * g[k]
        g[k] = cs[k] * g[k]
        resid = abs(g[k + 1])
        if resid <= tol
            y = H[1:k, 1:k] \ g[1:k]
            x = V[:, 1:k] * y
            return GmresResultJ65(x, k, resid)
        end
    end
    y = H[1:m, 1:m] \ g[1:m]
    x = V[:, 1:m] * y
    resid = sqrt(sum(abs2, A * x - b))
    return GmresResultJ65(x, m, resid)
end
