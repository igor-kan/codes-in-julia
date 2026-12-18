abstract type AbstractAlgorithm_DoolittleLu end

struct Engine_DoolittleLu <: AbstractAlgorithm_DoolittleLu
    checked::Bool
end

Engine_DoolittleLu() = Engine_DoolittleLu(true)
algorithm_slug(::Engine_DoolittleLu) = :doolittle_lu_jl_d71
