using Test
@testset "rk4_pendulum_jl_d1223_unit" begin
    @test validate_nonempty_RkPend([1.0]) == 1
    st = PendulumState(0.5, 0.0, 1.0 - cos(0.5))
    e0 = st.energy
    for _ in 1:100; st = rk4_pendulum_step(st.theta, st.omega, 1.0, 0.02); end
    verify_close_RkPend(st.energy, e0, 1e-6)
end
