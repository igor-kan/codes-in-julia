using Test
@testset "tanh_sinh_quadrature_jl_d65_props" begin
    @test sum(parallel_norms_TanhSinh([[1.0, 2.0], [3.0]])) == 14.0
    cfg2 = TanhSinhConfigJ65(0.25, 40)
    verify_close_TanhSinh(tanh_sinh_integrate(x -> 1.0, 2.0, 5.0, cfg2), 3.0, 1e-10)
    verify_close_TanhSinh(tanh_sinh_integrate(x -> x, 0.0, 1.0, cfg2), 0.5, 1e-10)
    verify_close_TanhSinh(tanh_sinh_integrate(x -> x^3, 0.0, 2.0, cfg2), 4.0, 1e-8)
end
