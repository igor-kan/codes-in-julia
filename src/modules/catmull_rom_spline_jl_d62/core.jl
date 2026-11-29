function catmull_rom_point(p0::NTuple{2, Float64}, p1::NTuple{2, Float64}, p2::NTuple{2, Float64}, p3::NTuple{2, Float64}, t::Float64)
    t2 = t * t
    t3 = t2 * t
    x = 0.5 * (2.0 * p1[1] + (-p0[1] + p2[1]) * t + (2.0 * p0[1] - 5.0 * p1[1] + 4.0 * p2[1] - p3[1]) * t2 + (-p0[1] + 3.0 * p1[1] - 3.0 * p2[1] + p3[1]) * t3)
    y = 0.5 * (2.0 * p1[2] + (-p0[2] + p2[2]) * t + (2.0 * p0[2] - 5.0 * p1[2] + 4.0 * p2[2] - p3[2]) * t2 + (-p0[2] + 3.0 * p1[2] - 3.0 * p2[2] + p3[2]) * t3)
    return (x, y)
end

function catmull_rom_sample(points::Vector{NTuple{2, Float64}}, samples_per_segment::Int)
    n = length(points)
    n < 2 && return copy(points)
    samples_per_segment >= 1 || throw(ArgumentError("samples_per_segment must be positive"))
    extended = vcat([points[1]], points, [points[end]])
    out = Tuple{Float64, Float64}[]
    for i in 2:(length(extended) - 2)
        for s in 0:(samples_per_segment - 1)
            push!(out, catmull_rom_point(extended[i - 1], extended[i], extended[i + 1], extended[i + 2], s / samples_per_segment))
        end
    end
    push!(out, points[end])
    return out
end
