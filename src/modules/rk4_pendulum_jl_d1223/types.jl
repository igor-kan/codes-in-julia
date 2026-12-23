struct PendulumState
    theta::Float64
    omega::Float64
    energy::Float64
end

struct ModuleMeta_RkPend
    slug::Symbol
    version::Int
end
