abstract type AbstractAlgorithm_TanhSinh end

struct Engine_TanhSinh <: AbstractAlgorithm_TanhSinh
    checked::Bool
end

Engine_TanhSinh() = Engine_TanhSinh(true)
algorithm_slug(::Engine_TanhSinh) = :tanh_sinh_quadrature_jl_d65
