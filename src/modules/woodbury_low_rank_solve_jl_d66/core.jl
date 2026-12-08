using LinearAlgebra

function woodbury_solve(A::Matrix{Float64}, U::Matrix{Float64}, C::Matrix{Float64}, V::Matrix{Float64}, b::Vector{Float64})
    Ainv = inv(A)
    Ainv_b = Ainv * b
    Ainv_U = Ainv * U
    small = inv(C) + V * Ainv_U
    correction = Ainv_U * (small \ (V * Ainv_b))
    return Ainv_b - correction
end

function woodbury_residual(A::Matrix{Float64}, U::Matrix{Float64}, C::Matrix{Float64}, V::Matrix{Float64}, b::Vector{Float64}, x::Vector{Float64})
    full = A + U * C * V
    return maximum(abs.(full * x .- b))
end
