function euler_circuit(n::Int, edges::Vector{Tuple{Int, Int}})
    n <= 0 && return EulerResultJ65(isempty(edges), Int[])
    adj = [Int[] for _ in 1:n]
    indeg = zeros(Int, n)
    outdeg = zeros(Int, n)
    for (u, v) in edges
        (1 <= u <= n && 1 <= v <= n) || return EulerResultJ65(false, Int[])
        push!(adj[u], v)
        outdeg[u] += 1
        indeg[v] += 1
    end
    if any(outdeg[i] != indeg[i] for i in 1:n)
        return EulerResultJ65(false, Int[])
    end
    start = findfirst(i -> outdeg[i] > 0, 1:n)
    start === nothing && return EulerResultJ65(isempty(edges), Int[])
    ptr = ones(Int, n)
    stack = Int[start]
    circuit = Int[]
    while !isempty(stack)
        u = stack[end]
        if ptr[u] <= length(adj[u])
            v = adj[u][ptr[u]]
            ptr[u] += 1
            push!(stack, v)
        else
            push!(circuit, pop!(stack))
        end
    end
    reverse!(circuit)
    return EulerResultJ65(length(circuit) - 1 == length(edges), circuit)
end
