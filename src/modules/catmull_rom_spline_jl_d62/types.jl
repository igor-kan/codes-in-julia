struct CatmullRomChain
    points::Vector{NTuple{2, Float64}}
    samples_per_segment::Int
end

struct ModuleMeta_Catmull
    slug::Symbol
    version::Int
end
