abstract type AbstractAlgorithm_HouseQR end

struct Engine_HouseQR <: AbstractAlgorithm_HouseQR
    checked::Bool
end

Engine_HouseQR() = Engine_HouseQR(true)
algorithm_slug(::Engine_HouseQR) = :qr_householder_jl_d1223
