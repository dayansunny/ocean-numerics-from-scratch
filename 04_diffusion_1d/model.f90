! 04 - One-dimensional diffusion
!
!   dC/dt = K d2C/dx2
!
! Forward time, centred space (FTCS) on a 2000 m channel with no-flux ends.
! The initial condition is a Gaussian of width s0, and the exact solution
! stays Gaussian with variance s0^2 + 2 K t, so the scheme can be checked
! directly. The scheme is stable only when r = K dt / dx^2 <= 1/2.
! Usage: ./model [dt]   (default 5 s, i.e. r = 0.25)
program diffusion_1d
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  integer, parameter :: nx = 200
  real(dp), parameter :: dx = 10.0_dp, kdiff = 5.0_dp, tmax = 2000.0_dp
  real(dp), parameter :: x0 = 1000.0_dp, s0 = 30.0_dp, amp = 2.0_dp
  real(dp) :: x(nx), c(nx), cnew(nx), ce(nx), dt, r, t
  character(len=32) :: arg
  integer :: i, n, nt, u

  dt = 5.0_dp
  if (command_argument_count() > 0) then
    call get_command_argument(1, arg)
    read(arg, *) dt
  end if
  r = kdiff * dt / dx**2
  if (r > 0.5_dp) write(*, '(a, f5.2, a)') ' warning: r =', r, ' > 0.5, FTCS will be unstable'
  nt = nint(tmax / dt)

  do i = 1, nx
    x(i) = (i - 0.5_dp) * dx
  end do
  c = exact(0.0_dp)

  open(newunit=u, file='output/diffusion_r' // label(r) // '.txt', status='replace')
  write(u, '(a, f6.3)') '# r = K dt / dx^2 =', r
  write(u, '(a)') '# t  x  numerical  exact'
  t = 0
  do n = 1, nt
    ! zero-flux ends: mirror the neighbour into the boundary point
    cnew(2:nx-1) = c(2:nx-1) + r * (c(3:nx) - 2 * c(2:nx-1) + c(1:nx-2))
    cnew(1) = cnew(2)
    cnew(nx) = cnew(nx-1)
    c = cnew
    t = n * dt
    if (mod(n, nt / 4) == 0) then
      ce = exact(t)
      do i = 1, nx
        write(u, '(4es16.7e3)') t, x(i), c(i), ce(i)
      end do
    end if
  end do
  close(u)

contains

  ! exact(t) returns the whole profile: a spreading Gaussian
  function exact(t) result(e)
    real(dp), intent(in) :: t
    real(dp) :: e(nx), var
    var = s0**2 + 2 * kdiff * t
    e = amp * s0 / sqrt(var) * exp(-(x - x0)**2 / (2 * var))
  end function

  function label(v) result(s)
    real(dp), intent(in) :: v
    character(len=4) :: s
    write(s, '(f4.2)') v
  end function

end program diffusion_1d
