function hull_cross(o::HullPoint, a::HullPoint, b::HullPoint)
    return (a.x - o.x) * (b.y - o.y) - (a.y - o.y) * (b.x - o.x)
end

function convex_hull(points::Vector{HullPoint})
    n = length(points)
    n == 0 && return HullPoint[]
    pts = sort(points, by = p -> (p.x, p.y))
    if n == 1
        return copy(pts)
    end
    lower = HullPoint[]
    for p in pts
        while length(lower) >= 2 && hull_cross(lower[end - 1], lower[end], p) <= 0.0
            pop!(lower)
        end
        push!(lower, p)
    end
    upper = HullPoint[]
    for p in Iterators.reverse(pts)
        while length(upper) >= 2 && hull_cross(upper[end - 1], upper[end], p) <= 0.0
            pop!(upper)
        end
        push!(upper, p)
    end
    pop!(lower)
    pop!(upper)
    return vcat(lower, upper)
end
