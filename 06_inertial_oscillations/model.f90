! 06 - Inertial oscillations
!
!   du/dt =  f v,     dv/dt = -f u
!
! With no forcing or friction, a current started at speed |U| turns
! clockwise (northern hemisphere) at the inertial frequency f and traces a
! circle of radius |U|/f, forever. The speed should never change, which
! makes this a clean test of how each time-stepping scheme treats an
! oscillation:
!   explicit (forward)        speed grows by sqrt(1 + (f dt)^2) each step
!   implicit (backward)       speed decays by the same factor
!   semi-implicit (trapezoid) speed conserved exactly
!   predictor-corrector       speed grows, much more slowly than explicit
! Latitude 15 N, u = v = 0.5 m/s initially, dt = 1 h, run 100 h.
program inertial_oscillations
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  real(dp), parameter :: pi = acos(-1.0_dp)
  real(dp), parameter :: omega = 7.2921e-5_dp           ! Earth's rotation rate (rad/s)
  real(dp), parameter :: lat = 15.0_dp
  real(dp), parameter :: dt = 3600.0_dp, tmax = 100 * 3600.0_dp
  integer, parameter :: ns = 4
  real(dp) :: f, a, s(4, ns), t
  integer :: n, nt, k, unit

  f = 2 * omega * sin(lat * pi / 180)
  a = f * dt
  nt = nint(tmax / dt)
  ! s(:, k) = (u, v, x, y) for scheme k
  do k = 1, ns
    s(:, k) = [0.5_dp, 0.5_dp, 0.0_dp, 0.0_dp]
  end do

  open(newunit=unit, file='output/inertial.txt', status='replace')
  write(unit, '(a, es14.6e3, a, f8.3)') '# f =', f, ' 1/s,  f*dt =', a
  write(unit, '(a)') '# t  then (u v x y) for explicit, implicit, semi_implicit, predictor_corrector'
  write(unit, '(17es15.6e3)') 0.0_dp, s
  do n = 1, nt
    t = n * dt
    call explicit(s(:, 1))
    call implicit(s(:, 2))
    call semi_implicit(s(:, 3))
    call predictor_corrector(s(:, 4))
    write(unit, '(17es15.6e3)') t, s
  end do
  close(unit)

contains

  ! Each step updates (u, v), then moves the particle with the new velocity

  subroutine explicit(p)
    real(dp), intent(inout) :: p(4)
    real(dp) :: un, vn
    un = p(1) + a * p(2)
    vn = p(2) - a * p(1)
    call move(p, un, vn)
  end subroutine

  subroutine implicit(p)
    ! Solve un = u + a vn and vn = v - a un together
    real(dp), intent(inout) :: p(4)
    real(dp) :: un, vn
    un = (p(1) + a * p(2)) / (1 + a**2)
    vn = p(2) - a * un
    call move(p, un, vn)
  end subroutine

  subroutine semi_implicit(p)
    ! Coriolis term averaged between old and new time levels (trapezoidal)
    real(dp), intent(inout) :: p(4)
    real(dp) :: un, vn, b
    b = 0.25_dp * a**2
    un = ((1 - b) * p(1) + a * p(2)) / (1 + b)
    vn = ((1 - b) * p(2) - a * p(1)) / (1 + b)
    call move(p, un, vn)
  end subroutine

  subroutine predictor_corrector(p)
    ! Heun: explicit predictor, then average the two tendencies
    real(dp), intent(inout) :: p(4)
    real(dp) :: us, vs, un, vn
    us = p(1) + a * p(2)
    vs = p(2) - a * p(1)
    un = p(1) + 0.5_dp * a * (p(2) + vs)
    vn = p(2) - 0.5_dp * a * (p(1) + us)
    call move(p, un, vn)
  end subroutine

  subroutine move(p, un, vn)
    real(dp), intent(inout) :: p(4)
    real(dp), intent(in) :: un, vn
    p(3) = p(3) + 0.5_dp * (p(1) + un) * dt
    p(4) = p(4) + 0.5_dp * (p(2) + vn) * dt
    p(1) = un
    p(2) = vn
  end subroutine

end program inertial_oscillations
