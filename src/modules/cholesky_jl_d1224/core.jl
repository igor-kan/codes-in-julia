function cholesky_ll(a::Matrix{Float64})
    n = size(a, 1)
    l = zeros(Float64, n, n)
    for i in 1:n
        for j in 1:i
            s = a[i, j]
            for k in 1:(j - 1)
                s -= l[i, k] * l[j, k]
            end
            l[i, j] = (i == j) ? sqrt(s) : (s / l[j, j])
        end
    end
    return CholFactor(l, n, minimum(l[i, i] for i in 1:n))
end
