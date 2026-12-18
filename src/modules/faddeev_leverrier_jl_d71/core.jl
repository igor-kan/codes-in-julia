function charpoly_coeffs(A::Matrix{Float64})
    n, m = size(A)
    n == m || throw(FaddeevError(:shape, "matrix must be square"))
    n >= 1 || throw(FaddeevError(:size, "matrix must be non-empty"))
    c = zeros(Float64, n + 1)
    c[1] = 1.0
    B = Matrix{Float64}(I, n, n)
    for k in 1:n
        B = A * B
        tr = 0.0
        for i in 1:n
            tr += B[i, i]
        end
        ck = -tr / k
        c[k + 1] = ck
        for i in 1:n
            B[i, i] += ck
        end
    end
    return c
end

function charpoly_eval(c::Vector{Float64}, lambda::Float64)
    val = 0.0
    for coeff in c
        val = val * lambda + coeff
    end
    return val
end
