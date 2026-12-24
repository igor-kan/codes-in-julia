function newton_poly(coeffs::Vector{Float64}, x0::Float64; tol::Float64 = 1e-12)
    x = x0
    for it in 1:50
        p = 0.0; dp = 0.0
        for c in coeffs
            dp = dp * x + p
            p = p * x + c
        end
        abs(p) < tol && return PolyRootOut(x, abs(p), it)
        x -= p / dp
    end
    return PolyRootOut(x, 0.0, 50)
end
