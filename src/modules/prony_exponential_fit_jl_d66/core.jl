using LinearAlgebra

function prony_fit(samples::Vector{Float64}, order::Int)
    n = length(samples)
    order >= 1 || throw(PronyError(:order, "order must be positive"))
    n >= 2 * order || throw(PronyError(:samples, "need at least twice the order samples"))
    rows = n - order
    hankel = zeros(Float64, rows, order)
    target = zeros(Float64, rows)
    for i in 1:rows
        target[i] = samples[order + i]
        for j in 1:order
            hankel[i, j] = samples[order + i - j]
        end
    end
    coeffs = hankel \ target
    companion = zeros(Float64, order, order)
    for j in 1:order
        companion[j, order] = coeffs[order - j + 1]
    end
    for i in 2:order
        companion[i, i - 1] = 1.0
    end
    poles = eigvals(companion)
    vandermonde = zeros(ComplexF64, order, order)
    for i in 1:order
        for j in 1:order
            vandermonde[i, j] = poles[j]^(i - 1)
        end
    end
    amplitudes = vandermonde \ ComplexF64.(samples[1:order])
    return PronyModelJ66(poles, amplitudes)
end

function prony_samples(model::PronyModelJ66, count::Int)
    out = zeros(Float64, count)
    for i in 1:count
        acc = 0.0 + 0.0im
        for j in eachindex(model.poles)
            acc += model.amplitudes[j] * model.poles[j]^(i - 1)
        end
        out[i] = real(acc)
    end
    return out
end
