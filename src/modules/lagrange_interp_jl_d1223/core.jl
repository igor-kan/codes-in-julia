function build_lagrange(xs::Vector{Float64})
    n = length(xs)
    w = ones(Float64, n)
    for j in 1:n
        for k in 1:n
            j == k && continue
            w[j] /= (xs[j] - xs[k])
        end
    end
    return LagMesh(xs, w, n - 1)
end

function eval_lagrange(mesh::LagMesh, ys::Vector{Float64}, x::Float64)
    for i in eachindex(mesh.xs)
        abs(x - mesh.xs[i]) < 1e-14 && return ys[i]
    end
    num = 0.0; den = 0.0
    for i in eachindex(mesh.xs)
        t = mesh.weights[i] / (x - mesh.xs[i])
        num += t * ys[i]; den += t
    end
    return num / den
end
