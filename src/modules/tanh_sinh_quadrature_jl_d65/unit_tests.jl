using Test
@testset "tanh_sinh_quadrature_jl_d65_unit" begin
    @test validate_nonempty_TanhSinh([1.0]) == 1
    cfg = TanhSinhConfigJ65(0.25, 40)
    verify_close_TanhSinh(tanh_sinh_integrate(x -> x^2, 0.0, 1.0, cfg), 1.0 / 3.0, 1e-8)
    verify_close_TanhSinh(tanh_sinh_integrate(exp, 0.0, 1.0, cfg), exp(1.0) - 1.0, 1e-8)
end
