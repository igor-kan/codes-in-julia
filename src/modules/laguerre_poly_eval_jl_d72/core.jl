function laguerre_eval(n::Int, x::Float64)
    n >= 0 || throw(LaguerreBasisError(:degree, "degree must be nonnegative"))
    n == 0 && return 1.0
    l_prev = 1.0
    l_curr = 1.0 - x
    for k in 1:(n - 1)
        l_next = ((2 * k + 1 - x) * l_curr - k * l_prev) / (k + 1)
        l_prev = l_curr
        l_curr = l_next
    end
    return l_curr
end

function laguerre_series_eval(coeffs::Vector{Float64}, x::Float64)
    isempty(coeffs) && throw(LaguerreBasisError(:coeffs, "coefficient vector must be non-empty"))
    s = 0.0
    for (i, c) in enumerate(coeffs)
        s += c * laguerre_eval(i - 1, x)
    end
    return s
end
