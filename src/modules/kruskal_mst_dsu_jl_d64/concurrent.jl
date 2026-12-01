function parallel_norms_Kruskal(batches::Vector{Vector{Float64}})
    out = zeros(Float64, length(batches))
    Threads.@threads for i in eachindex(batches)
        out[i] = fast_norm2_Kruskal(batches[i])
    end
    return out
end
