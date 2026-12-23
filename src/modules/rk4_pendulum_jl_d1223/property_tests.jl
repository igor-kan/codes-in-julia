using Test
@testset "rk4_pendulum_jl_d1223_props" begin
    @test sum(parallel_norms_RkPend([[1.0, 2.0], [3.0]])) == 14.0
    st = rk4_pendulum_step(0.0, 0.0, 9.81, 0.01)
    verify_close_RkPend(st.theta, 0.0, 1e-14)
    verify_close_RkPend(st.omega, 0.0, 1e-14)
end
