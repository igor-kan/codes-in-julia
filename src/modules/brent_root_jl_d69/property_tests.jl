using Test
@testset "brent_root_jl_d69_props" begin
    @test sum(parallel_norms_BrentRoot([[1.0, 2.0], [3.0]])) == 14.0
    cube = brent_root(x -> x^3 - 27.0, 2.0, 4.0, BrentConfigD69(1e-12, 200))
    verify_close_BrentRoot(cube, 3.0, 1e-9)
    for k in [2.0, 5.0, 10.0]
        root = brent_root(x -> x^2 - k, 0.0, k + 1.0, BrentConfigD69(1e-10, 200))
        verify_close_BrentRoot(root^2, k, 1e-7)
    end
    @test brent_root(x -> x - 1.0, 0.0, 2.0, BrentConfigD69(1e-12, 50)) > 0.0
end
