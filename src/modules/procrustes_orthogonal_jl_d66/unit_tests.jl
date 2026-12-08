using Test
@testset "procrustes_orthogonal_jl_d66_unit" begin
    @test validate_nonempty_Procrustes([1.0]) == 1
    theta = pi / 6
    R = [cos(theta) -sin(theta); sin(theta) cos(theta)]
    X = [1.0 0.0; 0.0 1.0]
    fit = procrustes_fit(X, R)
    verify_close_Procrustes(maximum(abs.(fit.rotation .- R)), 0.0, 1e-10)
    verify_close_Procrustes(fit.residual, 0.0, 1e-10)
    verify_close_Procrustes(maximum(abs.(transpose(fit.rotation) * fit.rotation .- Matrix{Float64}(I, 2, 2))), 0.0, 1e-10)
end
