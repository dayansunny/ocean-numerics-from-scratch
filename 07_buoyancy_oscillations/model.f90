! 07 - Buoyancy (Brunt-Vaisala) oscillations
!
! A small object of fixed density rho_obj sits in water whose density
! increases linearly from 1025.0 kg/m3 at the surface to 1026.0 kg/m3 at
! 100 m. Released away from its equilibrium depth, it oscillates about the
! depth where it is neutrally buoyant:
!
!   dw/dt = -g (rho_obj - rho_water(z)) / rho_obj - r w,     dz/dt = w
!
! With r = 0 this is a harmonic oscillator with frequency
!   N = sqrt(g / rho_obj * d rho / d|z|),
! the buoyancy frequency. The scheme updates w first and then moves the
! object with the new w (forward-backward), which keeps the oscillation
! neutral for N dt < 2. Friction r is treated implicitly.
! Three runs: released at 20 m and 70 m without friction, and at 70 m with r.
program buoyancy_oscillations
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  real(dp), parameter :: g = 9.81_dp
  real(dp), parameter :: zmax = 100.0_dp                  ! depth of the stratified layer (m)
  real(dp), parameter :: rho_top = 1025.0_dp, rho_bot = 1026.0_dp
  real(dp), parameter :: rho_obj = 1025.4_dp
  real(dp), parameter :: dt = 10.0_dp, tmax = 3 * 3600.0_dp
  real(dp), parameter :: z0(3) = [-20.0_dp, -70.0_dp, -70.0_dp]   ! z is negative downward
  real(dp), parameter :: r(3) = [0.0_dp, 0.0_dp, 1.0e-3_dp]       ! friction (1/s)
  real(dp) :: drdz, z(3), w(3), rho_w(3)
  integer :: n, nt, unit

  drdz = (rho_bot - rho_top) / zmax
  nt = nint(tmax / dt)
  z = z0
  w = 0

  open(newunit=unit, file='output/buoyancy.txt', status='replace')
  write(unit, '(a, f8.3, a, es12.4e3)') '# equilibrium depth (m) =', -(rho_obj - rho_top) / drdz, &
       '   N (1/s) =', sqrt(g / rho_obj * drdz)
  write(unit, '(a)') '# t  z_20m  z_70m  z_70m_friction  w_20m  w_70m  w_70m_friction'
  write(unit, '(7es15.6e3)') 0.0_dp, z, w
  do n = 1, nt
    rho_w = rho_top + drdz * abs(z)
    w = (w - dt * g * (rho_obj - rho_w) / rho_obj) / (1 + r * dt)
    z = z + w * dt
    write(unit, '(7es15.6e3)') n * dt, z, w
  end do
  close(unit)

end program buoyancy_oscillations
