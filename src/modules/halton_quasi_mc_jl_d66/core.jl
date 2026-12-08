function prime_bases(count::Int)
    out = Int[]
    candidate = 2
    while length(out) < count
        isprime = true
        for p in out
            p * p > candidate && break
            if candidate % p == 0
                isprime = false
                break
            end
        end
        isprime && push!(out, candidate)
        candidate += 1
    end
    return out
end

function halton_coordinate(index::Int, base::Int)
    result = 0.0
    factor = 1.0 / base
    n = index
    while n > 0
        result += factor * (n % base)
        n = n ÷ base
        factor /= base
    end
    return result
end

function halton_point(index::Int, bases::Vector{Int})
    return [halton_coordinate(index, b) for b in bases]
end

function halton_integrate(f::Function, cfg::HaltonConfigJ66)
    bases = prime_bases(cfg.dims)
    total = 0.0
    for i in 1:cfg.samples
        total += f(halton_point(i, bases))
    end
    return total / cfg.samples
end
