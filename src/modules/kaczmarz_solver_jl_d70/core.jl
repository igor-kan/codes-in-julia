function kaczmarz_solve(A::Matrix{Float64}, b::Vector{Float64}, cfg::KaczmarzConfigD70)
    m, n = size(A)
    length(b) == m || throw(KaczmarzError(:shape, "row count and rhs length differ"))
    m >= 1 || throw(KaczmarzError(:size, "need at least one row"))
    x = zeros(Float64, n)
    for _ in 1:cfg.iterations
        for i in 1:m
            row = @view A[i, :]
            denom = sum(abs2, row)
            denom > 0.0 || continue
            r = b[i] - sum(row .* x)
            x .+= (r / denom) .* row
        end
        sqrt(sum(abs2, A * x - b)) <= cfg.tol && break
    end
    return x
end
