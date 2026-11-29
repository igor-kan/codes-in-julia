abstract type AbstractAlgorithm_Catmull end

struct Engine_Catmull <: AbstractAlgorithm_Catmull
    checked::Bool
end

Engine_Catmull() = Engine_Catmull(true)
algorithm_slug(::Engine_Catmull) = :catmull_rom_spline_jl_d62
