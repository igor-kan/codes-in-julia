function cn_thomas(lower::Vector{Float64}, diag::Vector{Float64}, upper::Vector{Float64}, rhs::Vector{Float64})
    n = length(diag)
    n == 0 && return Float64[]
    c = copy(upper)
    d = copy(rhs)
    b = copy(diag)
    for i in 2:n
        m = lower[i] / b[i - 1]
        b[i] -= m * c[i - 1]
        d[i] -= m * d[i - 1]
    end
    x = zeros(Float64, n)
    x[n] = d[n] / b[n]
    for i in (n - 1):-1:1
        x[i] = (d[i] - c[i] * x[i + 1]) / b[i]
    end
    return x
end

function crank_nicolson_step(u::Vector{Float64}, grid::HeatGridCNJ67, dt::Float64)
    n = length(u)
    n == grid.nx || throw(CrankNicolsonError(:shape, "field length must equal nx"))
    n >= 3 || throw(CrankNicolsonError(:small, "need at least three nodes"))
    r = grid.alpha * dt / (grid.dx * grid.dx)
    interior = n - 2
    lower = fill(-0.5 * r, interior)
    upper = fill(-0.5 * r, interior)
    diag = fill(1.0 + r, interior)
    rhs = zeros(Float64, interior)
    for k in 1:interior
        i = k + 1
        rhs[k] = 0.5 * r * u[i - 1] + (1.0 - r) * u[i] + 0.5 * r * u[i + 1]
    end
    sol = cn_thomas(lower, diag, upper, rhs)
    out = copy(u)
    for k in 1:interior
        out[k + 1] = sol[k]
    end
    return out
end
