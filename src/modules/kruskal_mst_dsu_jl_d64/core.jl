function dsu_new(n::Int)
    return DisjointSet(collect(1:n), zeros(Int, n))
end

function dsu_find(ds::DisjointSet, x::Int)
    root = x
    while ds.parent[root] != root
        ds.parent[root] = ds.parent[ds.parent[root]]
        root = ds.parent[root]
    end
    return root
end

function dsu_union!(ds::DisjointSet, a::Int, b::Int)
    ra = dsu_find(ds, a)
    rb = dsu_find(ds, b)
    ra == rb && return false
    if ds.rank[ra] < ds.rank[rb]
        ds.parent[ra] = rb
    elseif ds.rank[ra] > ds.rank[rb]
        ds.parent[rb] = ra
    else
        ds.parent[rb] = ra
        ds.rank[ra] += 1
    end
    return true
end

struct MstResult
    weight::Int64
    chosen::Vector{WeightedEdge}
end

function kruskal_mst(n::Int, edges::Vector{WeightedEdge})
    ds = dsu_new(n)
    ordered = sort(edges, by = e -> (e.w, e.u, e.v))
    chosen = WeightedEdge[]
    total = Int64(0)
    for e in ordered
        if dsu_union!(ds, e.u, e.v)
            push!(chosen, e)
            total += e.w
        end
    end
    return MstResult(total, chosen)
end
