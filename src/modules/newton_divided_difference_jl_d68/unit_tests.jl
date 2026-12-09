using Test
@testset "newton_divided_difference_jl_d68_unit" begin
    @test validate_nonempty_DivDiff([1.0]) == 1
    xs = [0.0, 1.0, 2.0]
    ys = [1.0, 2.0, 5.0]
    tab = divided_differences(xs, ys)
    verify_close_DivDiff(eval_newton_poly(tab, 0.0), 1.0, 1e-12)
    verify_close_DivDiff(eval_newton_poly(tab, 1.0), 2.0, 1e-12)
    verify_close_DivDiff(eval_newton_poly(tab, 2.0), 5.0, 1e-12)
    verify_close_DivDiff(eval_newton_poly(tab, 3.0), 10.0, 1e-10)
end
