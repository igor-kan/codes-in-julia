function rk4_pendulum_step(theta::Float64, omega::Float64, k_gl::Float64, dt::Float64)
    f1(th, om) = om
    f2(th, om) = -k_gl * sin(th)
    k1t = f1(theta, omega); k1o = f2(theta, omega)
    k2t = f1(theta + 0.5*dt*k1t, omega + 0.5*dt*k1o); k2o = f2(theta + 0.5*dt*k1t, omega + 0.5*dt*k1o)
    k3t = f1(theta + 0.5*dt*k2t, omega + 0.5*dt*k2o); k3o = f2(theta + 0.5*dt*k2t, omega + 0.5*dt*k2o)
    k4t = f1(theta + dt*k3t, omega + dt*k3o); k4o = f2(theta + dt*k3t, omega + dt*k3o)
    nt = theta + (dt / 6.0) * (k1t + 2.0*k2t + 2.0*k3t + k4t)
    no = omega + (dt / 6.0) * (k1o + 2.0*k2o + 2.0*k3o + k4o)
    en = 0.5 * no * no + k_gl * (1.0 - cos(nt))
    return PendulumState(nt, no, en)
end
