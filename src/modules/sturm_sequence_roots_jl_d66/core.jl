function poly_trim(p::Vector{Float64})
    q = copy(p)
    while length(q) > 1 && abs(q[end]) < 1e-12
        pop!(q)
    end
    return q
end

function poly_eval(p::Vector{Float64}, x::Float64)
    result = 0.0
    for i in length(p):-1:1
        result = result * x + p[i]
    end
    return result
end

function poly_derivative(p::Vector{Float64})
    length(p) <= 1 && return [0.0]
    q = [(k - 1) * p[k] for k in 2:length(p)]
    return poly_trim(q)
end

function poly_remainder(a::Vector{Float64}, b::Vector{Float64})
    r = poly_trim(copy(a))
    divisor = poly_trim(copy(b))
    db = length(divisor) - 1
    while length(r) - 1 >= db && !(length(r) == 1 && abs(r[1]) < 1e-12)
        dr = length(r) - 1
        coef = r[end] / divisor[end]
        shift = dr - db
        for k in 1:length(divisor)
            r[k + shift] -= coef * divisor[k]
        end
        r = poly_trim(r)
    end
    return r
end

function poly_is_zero(p::Vector{Float64})
    return length(p) == 1 && abs(p[1]) < 1e-10
end

function sturm_sequence(p::Vector{Float64})
    seq = Vector{Vector{Float64}}()
    push!(seq, poly_trim(copy(p)))
    push!(seq, poly_derivative(p))
    while !poly_is_zero(seq[end])
        rem = poly_remainder(seq[end - 1], seq[end])
        poly_is_zero(rem) && break
        push!(seq, [-c for c in rem])
    end
    return seq
end

function sturm_sign_changes(seq::Vector{Vector{Float64}}, x::Float64)
    signs = Int[]
    for p in seq
        v = poly_eval(p, x)
        if abs(v) > 1e-12
            push!(signs, v > 0 ? 1 : -1)
        end
    end
    changes = 0
    for i in 2:length(signs)
        signs[i] != signs[i - 1] && (changes += 1)
    end
    return changes
end

function sturm_real_roots(p::Vector{Float64}, a::Float64, b::Float64)
    seq = sturm_sequence(p)
    return sturm_sign_changes(seq, a) - sturm_sign_changes(seq, b)
end
