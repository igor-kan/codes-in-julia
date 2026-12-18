abstract type AbstractAlgorithm_GivensQr end

struct Engine_GivensQr <: AbstractAlgorithm_GivensQr
    checked::Bool
end

Engine_GivensQr() = Engine_GivensQr(true)
algorithm_slug(::Engine_GivensQr) = :givens_qr_jl_d71
