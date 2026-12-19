! 08 - Wind-driven Ekman layer
!
!   du/dt =  f v + d/dz (Az du/dz)
!   dv/dt = -f u + d/dz (Az dv/dz)
!
! A steady northward wind stress is switched on over a resting ocean at
! 45 N. The model water column is 200 m deep with 1 m cells, a stress
! boundary condition at the surface and no slip at the bottom. Coriolis is
! semi-implicit (trapezoidal); vertical friction is explicit (stable for
! Az dt / dz^2 <= 1/2).
!
! The spin-up leaves inertial oscillations that die away only slowly, so the
! final profile is averaged over the last inertial period before it is
! compared with Ekman's (1905) steady solution.
program ekman_layer
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  integer, parameter :: nz = 200
  real(dp), parameter :: pi = acos(-1.0_dp)
  real(dp), parameter :: dz = 1.0_dp, az = 0.01_dp            ! cell size (m), eddy viscosity (m2/s)
  real(dp), parameter :: lat = 45.0_dp, rho = 1025.0_dp
  real(dp), parameter :: taux = 0.0_dp, tauy = 0.1_dp           ! wind stress (N/m2)
  real(dp), parameter :: dt = 20.0_dp, tmax = 10 * 86400.0_dp
  real(dp) :: f, alpha, beta, u(nz), v(nz), du(nz), dv(nz), un(nz), vn(nz)
  real(dp) :: um(nz), vm(nz), fu(0:nz), fv(0:nz), z(nz)
  integer :: k, n, nt, navg, unit, ts

  f = 2 * 7.2921e-5_dp * sin(lat * pi / 180)
  alpha = f * dt
  beta = 0.25_dp * alpha**2
  nt = nint(tmax / dt)
  navg = nint(2 * pi / f / dt)                  ! steps in one inertial period
  if (az * dt / dz**2 > 0.5_dp) stop 'diffusion unstable: reduce dt'
  do k = 1, nz
    z(k) = -(k - 0.5_dp) * dz                   ! cell centres
  end do
  u = 0; v = 0; um = 0; vm = 0

  open(newunit=ts, file='output/surface_timeseries.txt', status='replace')
  write(ts, '(a)') '# t(s)  u_surface  v_surface'
  do n = 1, nt
    ! Vertical momentum flux (positive downward) at cell faces
    fu(0) = taux / rho;  fv(0) = tauy / rho                 ! wind stress at the surface
    fu(1:nz-1) = az * (u(1:nz-1) - u(2:nz)) / dz
    fv(1:nz-1) = az * (v(1:nz-1) - v(2:nz)) / dz
    fu(nz) = az * u(nz) / (0.5_dp * dz)                     ! no slip half a cell below the last centre
    fv(nz) = az * v(nz) / (0.5_dp * dz)
    du = dt * (fu(0:nz-1) - fu(1:nz)) / dz
    dv = dt * (fv(0:nz-1) - fv(1:nz)) / dz
    ! Trapezoidal Coriolis with the friction increments du, dv included
    un = ((1 - beta) * u + alpha * v + du + 0.5_dp * alpha * dv) / (1 + beta)
    vn = ((1 - beta) * v - alpha * u + dv - 0.5_dp * alpha * du) / (1 + beta)
    u = un; v = vn
    if (n > nt - navg) then
      um = um + u / navg
      vm = vm + v / navg
    end if
    if (mod(n * nint(dt), 3600) == 0) write(ts, '(3es15.6e3)') n * dt, u(1), v(1)
  end do
  close(ts)

  open(newunit=unit, file='output/profile.txt', status='replace')
  write(unit, '(a, es14.6e3, a, es12.4e3, a, es12.4e3)') '# f =', f, '  Az =', az, '  tau_y =', tauy
  write(unit, '(a)') '# z  u_mean  v_mean   (averaged over the last inertial period)'
  do k = 1, nz
    write(unit, '(3es15.6e3)') z(k), um(k), vm(k)
  end do
  close(unit)

end program ekman_layer
