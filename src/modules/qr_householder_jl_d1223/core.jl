function householder_qr(a::Matrix{Float64})
    m, n = size(a)
    r = copy(a)
    q = Matrix{Float64}(undef, m, m)
    fill!(q, 0.0)
    for i in 1:m; q[i, i] = 1.0; end
    for k in 1:min(m - 1, n)
        x = r[k:m, k]
        sgn = x[1] >= 0.0 ? 1.0 : -1.0
        v = copy(x)
        v[1] += sgn * sqrt(sum(abs2, x))
        nv = sqrt(sum(abs2, v))
        nv < 1e-15 && continue
        v ./= nv
        r[k:m, k:n] .-= 2.0 .* v * (v' * r[k:m, k:n])
        q[:, k:m] .-= (q[:, k:m] * v) * (2.0 .* v')
    end
    return HouseholderQR(q, r, n)
end
