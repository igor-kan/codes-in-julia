struct GridCell
    row::Int
    col::Int
end

struct AStarResult
    distance::Int
    path::Vector{GridCell}
end

struct ModuleMeta_AStar
    slug::Symbol
    version::Int
end
