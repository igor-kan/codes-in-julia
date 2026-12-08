abstract type AbstractAlgorithm_CrankNicolson end

struct Engine_CrankNicolson <: AbstractAlgorithm_CrankNicolson
    checked::Bool
end

Engine_CrankNicolson() = Engine_CrankNicolson(true)
algorithm_slug(::Engine_CrankNicolson) = :crank_nicolson_heat_jl_d67
