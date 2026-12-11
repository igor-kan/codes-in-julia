using Test
@testset "natural_cubic_spline_jl_d69_props" begin
    @test sum(parallel_norms_SplineD69([[1.0, 2.0], [3.0]])) == 14.0
    xs = [0.0, 0.5, 1.0, 1.5, 2.0]
    for (slope, offset) in [(2.0, 1.0), (-1.5, 3.0)]
        ys = [slope * x + offset for x in xs]
        sp = natural_cubic_spline(xs, ys)
        for t in 0.1:0.4:1.9
            verify_close_SplineD69(eval_cubic_spline(sp, t), slope * t + offset, 1e-10)
        end
    end
    @test length(natural_cubic_spline([0.0, 1.0], [2.0, 4.0]).m) == 2
end
