abstract type AbstractAlgorithm_Kmp end

struct Engine_Kmp <: AbstractAlgorithm_Kmp
    checked::Bool
end

Engine_Kmp() = Engine_Kmp(true)
algorithm_slug(::Engine_Kmp) = :kmp_pattern_search_jl_d63
