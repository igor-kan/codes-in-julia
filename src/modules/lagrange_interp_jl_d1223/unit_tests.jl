using Test
@testset "lagrange_interp_jl_d1223_unit" begin
    @test validate_nonempty_BaryLag([1.0]) == 1
    xs = [0.0, 1.0, 2.0, 3.0]
    ys = [x^2 + 1.0 for x in xs]
    m = build_lagrange(xs)
    verify_close_BaryLag(eval_lagrange(m, ys, 1.5), 3.25, 1e-12)
end
