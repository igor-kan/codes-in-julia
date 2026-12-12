using Test
@testset "neville_interpolation_jl_d70_unit" begin
    @test validate_nonempty_Neville([1.0]) == 1
    xs = [0.0, 1.0, 2.0, 3.0]
    ys = [x^3 - 2.0 * x for x in xs]
    verify_close_Neville(neville_interp(xs, ys, 0.5), 0.125 - 1.0, 1e-12)
    verify_close_Neville(neville_interp(xs, ys, 1.75), 1.75^3 - 2.0 * 1.75, 1e-12)
    @test length(ys) == 4
end
