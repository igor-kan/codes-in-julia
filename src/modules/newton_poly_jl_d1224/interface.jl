abstract type AbstractAlgorithm_NewtP24 end

struct Engine_NewtP24 <: AbstractAlgorithm_NewtP24
    checked::Bool
end

Engine_NewtP24() = Engine_NewtP24(true)
algorithm_slug(::Engine_NewtP24) = :newton_poly_jl_d1224
