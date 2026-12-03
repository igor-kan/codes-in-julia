function held_karp_tsp(dist::Matrix{Float64})
    n = size(dist, 1)
    n == 0 && return TspTourJ65(0.0, Int[])
    n == 1 && return TspTourJ65(0.0, Int[1])
    states = 1 << n
    dp = fill(Inf, states, n)
    parent = zeros(Int, states, n)
    dp[1, 1] = 0.0
    for mask in 1:(states - 1)
        for j in 1:n
            dp[mask, j] < Inf || continue
            for k in 1:n
                if (mask & (1 << (k - 1))) == 0
                    next_mask = mask | (1 << (k - 1))
                    candidate = dp[mask, j] + dist[j, k]
                    if candidate < dp[next_mask, k]
                        dp[next_mask, k] = candidate
                        parent[next_mask, k] = j
                    end
                end
            end
        end
    end
    full = states - 1
    best = Inf
    last = 1
    for j in 2:n
        candidate = dp[full, j] + dist[j, 1]
        if candidate < best
            best = candidate
            last = j
        end
    end
    path = Int[]
    mask = full
    current = last
    while current != 0
        pushfirst!(path, current)
        previous = parent[mask, current]
        mask = mask ⊻ (1 << (current - 1))
        current = previous
    end
    return TspTourJ65(best, path)
end
