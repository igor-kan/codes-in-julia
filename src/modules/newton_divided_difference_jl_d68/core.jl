function divided_differences(xs::Vector{Float64}, ys::Vector{Float64})
    n = length(xs)
    length(ys) == n || throw(DivDiffError(:shape, "abscissa and ordinate lengths differ"))
    n == 0 && throw(DivDiffError(:empty, "need at least one node"))
    coef = copy(ys)
    for j in 1:(n - 1)
        for i in n:-1:(j + 1)
            coef[i] = (coef[i] - coef[i - 1]) / (xs[i] - xs[i - j])
        end
    end
    return DividedDifferenceTableD68(copy(xs), coef)
end

function eval_newton_poly(table::DividedDifferenceTableD68, t::Float64)
    n = length(table.coef)
    result = table.coef[n]
    for i in (n - 1):-1:1
        result = table.coef[i] + (t - table.xs[i]) * result
    end
    return result
end
