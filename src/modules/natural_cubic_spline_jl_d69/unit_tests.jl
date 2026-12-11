using Test
@testset "natural_cubic_spline_jl_d69_unit" begin
    @test validate_nonempty_SplineD69([1.0]) == 1
    xs = [0.0, 1.0, 2.0, 3.0]
    ys = [1.0, 3.0, 5.0, 7.0]
    sp = natural_cubic_spline(xs, ys)
    for (x, y) in zip(xs, ys)
        verify_close_SplineD69(eval_cubic_spline(sp, x), y, 1e-12)
    end
    verify_close_SplineD69(eval_cubic_spline(sp, 1.5), 4.0, 1e-12)
end
