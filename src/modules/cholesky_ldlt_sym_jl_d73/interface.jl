abstract type AbstractAlgorithm_LdltSym end

struct Engine_LdltSym <: AbstractAlgorithm_LdltSym
    checked::Bool
end

Engine_LdltSym() = Engine_LdltSym(true)
algorithm_slug(::Engine_LdltSym) = :cholesky_ldlt_sym_jl_d73
