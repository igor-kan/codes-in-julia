function kahn_toposort(n::Int, edges::Vector{Tuple{Int, Int}})
    n >= 1 || throw(KahnTopoError(:size, "vertex count must be positive"))
    adj = [Int[] for _ in 1:n]
    indeg = zeros(Int, n)
    for (u, v) in edges
        (1 <= u <= n && 1 <= v <= n) || throw(KahnTopoError(:vertex, "edge endpoint out of range"))
        u == v && throw(KahnTopoError(:self_loop, "self loops are not allowed"))
        push!(adj[u], v)
        indeg[v] += 1
    end
    queue = Int[]
    for i in 1:n
        indeg[i] == 0 && push!(queue, i)
    end
    order = Int[]
    head = 1
    while head <= length(queue)
        u = queue[head]
        head += 1
        push!(order, u)
        for v in adj[u]
            indeg[v] -= 1
            indeg[v] == 0 && push!(queue, v)
        end
    end
    return TopoOrderD72(order, length(order) == n)
end
