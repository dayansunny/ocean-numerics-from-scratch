! 09 - One-dimensional linear shallow-water waves
!
!   du/dt   = -g d(eta)/dx
!   deta/dt = -H du/dx
!
! A Gaussian bump on the sea surface splits into two gravity waves that
! travel left and right at c = sqrt(g H) without changing shape.
!
! Grid: Arakawa C (staggered). eta sits at cell centres, u at cell faces,
! so each derivative is a centred difference over one dx. Time stepping is
! forward-backward: u is stepped first, then eta with the new u. This is
! neutral (no growth, no damping) when c dt / dx <= 1.
! Closed basin: u = 0 at both walls. Usage: ./model [dt]  (default 0.5 s)
program shallow_water_1d
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  integer, parameter :: nx = 200                     ! eta points; u has nx+1 faces
  real(dp), parameter :: g = 9.81_dp, h = 10.0_dp
  real(dp), parameter :: dx = 10.0_dp, tmax = 60.0_dp
  real(dp), parameter :: x0 = 1000.0_dp, a0 = 0.1_dp, s0 = 50.0_dp
  real(dp) :: x(nx), eta(nx), u(nx+1), dt, c, cfl
  character(len=32) :: arg
  character(len=4) :: tag
  integer :: i, n, nt, unit

  dt = 0.5_dp
  if (command_argument_count() > 0) then
    call get_command_argument(1, arg)
    read(arg, *) dt
  end if
  c = sqrt(g * h)
  cfl = c * dt / dx
  nt = nint(tmax / dt)
  write(*, '(a, f6.2, a, f5.2)') ' wave speed (m/s) =', c, '   CFL =', cfl

  do i = 1, nx
    x(i) = (i - 0.5_dp) * dx
  end do
  eta = a0 * exp(-((x - x0) / s0)**2)
  u = 0

  write(tag, '(f4.2)') cfl
  open(newunit=unit, file='output/sw_cfl' // tag // '.txt', status='replace')
  write(unit, '(a, f8.4, a, f6.3)') '# c =', c, '   cfl =', cfl
  write(unit, '(a)') '# t  x  eta'
  call dump(0.0_dp)
  do n = 1, nt
    u(2:nx) = u(2:nx) - g * dt / dx * (eta(2:nx) - eta(1:nx-1))   ! walls: u(1) = u(nx+1) = 0
    eta = eta - h * dt / dx * (u(2:nx+1) - u(1:nx))
    if (mod(n, nt / 3) == 0) call dump(n * dt)
  end do
  close(unit)

contains

  subroutine dump(t)
    real(dp), intent(in) :: t
    do i = 1, nx
      write(unit, '(3es15.6e3)') t, x(i), eta(i)
    end do
  end subroutine

end program shallow_water_1d
