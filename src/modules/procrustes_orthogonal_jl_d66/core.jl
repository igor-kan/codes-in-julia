using LinearAlgebra

function orthogonal_procrustes(X::Matrix{Float64}, Y::Matrix{Float64})
    size(X) == size(Y) || throw(ProcrustesError(:shape, "matrices must share the same shape"))
    cross = transpose(X) * Y
    factors = svd(cross)
    return factors.U * factors.Vt
end

function procrustes_residual(X::Matrix{Float64}, Y::Matrix{Float64}, Q::Matrix{Float64})
    return sqrt(sum(abs2, X * Q - Y))
end

function procrustes_fit(X::Matrix{Float64}, Y::Matrix{Float64})
    Q = orthogonal_procrustes(X, Y)
    return ProcrustesFitJ66(Q, procrustes_residual(X, Y, Q))
end
