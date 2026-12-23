struct HouseholderQR
    q::Matrix{Float64}
    r::Matrix{Float64}
    cols::Int
end

struct ModuleMeta_HouseQR
    slug::Symbol
    version::Int
end
