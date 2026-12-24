function parallel_norms_Simp24(batches::Vector{Vector{Float64}})
    out = zeros(Float64, length(batches))
    Threads.@threads for i in eachindex(batches)
        out[i] = fast_norm2_Simp24(batches[i])
    end
    return out
end
