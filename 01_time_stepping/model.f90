! 01 - Time-stepping schemes on the decay equation
!
!   dC/dt = -k C,   C(0) = C0,   exact: C(t) = C0 exp(-k t)
!
! Compares forward Euler, backward Euler, the trapezoidal (Crank-Nicolson)
! scheme, the general theta scheme, Matsuno (Euler-backward predictor-
! corrector) and leapfrog. Writes the time series for one time step and the
! maximum error for a sequence of halved time steps, so the order of
! accuracy of each scheme can be measured.
program time_stepping
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  real(dp), parameter :: k = 1.0e-4_dp      ! decay rate (1/s)
  real(dp), parameter :: c0 = 100.0_dp      ! initial value
  real(dp), parameter :: tmax = 1.2e5_dp    ! run length (s), k*tmax = 12
  real(dp) :: dt
  integer :: i, u

  ! Time series at the coursework time step (k*dt = 0.12)
  dt = 1200.0_dp
  open(newunit=u, file='output/timeseries.txt', status='replace')
  write(u, '(a)') '# t  exact  euler_fwd  euler_bwd  trapezoidal  theta0.3  theta0.7  matsuno  leapfrog'
  call run(dt, u)
  close(u)

  ! Convergence: maximum absolute error over the run as dt is halved
  open(newunit=u, file='output/convergence.txt', status='replace')
  write(u, '(a)') '# dt  err_euler_fwd  err_euler_bwd  err_trapezoidal  err_matsuno'
  dt = 2400.0_dp
  do i = 1, 6
    call errors(dt, u)
    dt = dt / 2
  end do
  close(u)

contains

  ! One step of the theta scheme: theta=0 forward, 1 backward, 0.5 trapezoidal
  pure real(dp) function theta_step(c, a, theta)
    real(dp), intent(in) :: c, a, theta   ! a = k*dt
    theta_step = c * (1 - (1 - theta) * a) / (1 + theta * a)
  end function

  pure real(dp) function matsuno_step(c, a)
    real(dp), intent(in) :: c, a
    real(dp) :: cstar
    cstar = c - a * c            ! forward predictor
    matsuno_step = c - a * cstar ! backward corrector using the predicted value
  end function

  subroutine run(dt, u)
    real(dp), intent(in) :: dt
    integer, intent(in) :: u
    real(dp) :: a, t, cf, cb, ct, c3, c7, cm, clf_old, clf, clf_new
    integer :: n, nt
    a = k * dt
    nt = nint(tmax / dt)
    cf = c0; cb = c0; ct = c0; c3 = c0; c7 = c0; cm = c0
    ! Leapfrog needs two starting levels; take the second from the exact solution
    clf_old = c0
    clf = c0 * exp(-a)
    write(u, '(9es16.7e3)') 0.0_dp, c0, cf, cb, ct, c3, c7, cm, clf_old
    do n = 1, nt
      t = n * dt
      cf = theta_step(cf, a, 0.0_dp)
      cb = theta_step(cb, a, 1.0_dp)
      ct = theta_step(ct, a, 0.5_dp)
      c3 = theta_step(c3, a, 0.3_dp)
      c7 = theta_step(c7, a, 0.7_dp)
      cm = matsuno_step(cm, a)
      if (n > 1) then
        clf_new = clf_old - 2 * a * clf
        clf_old = clf
        clf = clf_new
      end if
      write(u, '(9es16.7e3)') t, c0 * exp(-k * t), cf, cb, ct, c3, c7, cm, clf
    end do
  end subroutine

  subroutine errors(dt, u)
    real(dp), intent(in) :: dt
    integer, intent(in) :: u
    real(dp) :: a, cf, cb, ct, cm, exact, e(4)
    integer :: n, nt
    a = k * dt
    nt = nint(tmax / dt)
    cf = c0; cb = c0; ct = c0; cm = c0
    e = 0
    do n = 1, nt
      cf = theta_step(cf, a, 0.0_dp)
      cb = theta_step(cb, a, 1.0_dp)
      ct = theta_step(ct, a, 0.5_dp)
      cm = matsuno_step(cm, a)
      exact = c0 * exp(-k * n * dt)
      e = max(e, abs([cf, cb, ct, cm] - exact))
    end do
    write(u, '(5es16.7e3)') dt, e
  end subroutine

end program time_stepping
