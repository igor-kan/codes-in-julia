function union_find(n::Int)
    n >= 0 || throw(ArgumentError("n must be non-negative"))
    return UnionFind(collect(1:n), zeros(Int, n), n)
end

function find_root(uf::UnionFind, x::Int)
    root = x
    while uf.parent[root] != root
        root = uf.parent[root]
    end
    while uf.parent[x] != root
        nxt = uf.parent[x]
        uf.parent[x] = root
        x = nxt
    end
    return root
end

function union_sets(uf::UnionFind, a::Int, b::Int)
    ra = find_root(uf, a)
    rb = find_root(uf, b)
    ra == rb && return false
    if uf.rank[ra] < uf.rank[rb]
        ra, rb = rb, ra
    end
    uf.parent[rb] = ra
    if uf.rank[ra] == uf.rank[rb]
        uf.rank[ra] += 1
    end
    uf.components -= 1
    return true
end
