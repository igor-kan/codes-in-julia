function successor_node(f::Vector{Int}, i::Int)
    v = f[i]
    v == 0 && return 0
    (1 <= v <= length(f)) || throw(FloydCycleError(:edge, "successor out of range"))
    return v
end

function floyd_cycle(f::Vector{Int}, start::Int)
    n = length(f)
    n >= 1 || throw(FloydCycleError(:size, "successor table must be non-empty"))
    (1 <= start <= n) || throw(FloydCycleError(:start, "start index out of range"))
    slow = start
    fast = start
    while true
        slow = successor_node(f, slow)
        slow == 0 && return CycleInfoD72(false, 0, 0)
        fast = successor_node(f, fast)
        fast == 0 && return CycleInfoD72(false, 0, 0)
        fast = successor_node(f, fast)
        fast == 0 && return CycleInfoD72(false, 0, 0)
        slow == fast && break
    end
    mu = 0
    slow = start
    while slow != fast
        slow = successor_node(f, slow)
        fast = successor_node(f, fast)
        mu += 1
    end
    lam = 1
    fast = successor_node(f, slow)
    while fast != slow
        fast = successor_node(f, fast)
        lam += 1
    end
    return CycleInfoD72(true, mu, lam)
end
