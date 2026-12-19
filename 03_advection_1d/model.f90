! 03 - One-dimensional advection
!
!   dC/dt + u dC/dx = 0
!
! A Gaussian hump is carried once around a periodic channel (1000 m long,
! dx = 10 m, u = 1 m/s), so the exact answer at the end is the initial
! condition. Five schemes are compared:
!   FTCS            forward time, centred space    (unconditionally unstable)
!   upwind          forward time, one-sided space  (stable for CFL <= 1, diffusive)
!   Lax-Friedrichs  FTCS with the centre value replaced by a neighbour average
!   leapfrog        centred time, centred space    (neutral, dispersive)
!   Lax-Wendroff    second order in time and space (dispersive)
! The CFL number is u*dt/dx. Usage: ./model [cfl]   (default 0.5)
program advection_1d
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  integer, parameter :: nx = 100, nscheme = 5
  real(dp), parameter :: dx = 10.0_dp, u = 1.0_dp
  real(dp), parameter :: length = nx * dx
  character(len=14), parameter :: names(nscheme) = &
       [character(len=14) :: 'ftcs', 'upwind', 'lax_friedrichs', 'leapfrog', 'lax_wendroff']
  real(dp) :: x(nx), c0(nx), c(nx, nscheme), cold_lf(nx), cfl, dt
  character(len=32) :: arg
  integer :: n, nt, s, i, unit

  cfl = 0.5_dp
  if (command_argument_count() > 0) then
    call get_command_argument(1, arg)
    read(arg, *) cfl
  end if
  dt = cfl * dx / abs(u)
  nt = nint(length / (abs(u) * dt))        ! exactly one trip around the channel

  do i = 1, nx
    x(i) = (i - 0.5_dp) * dx
  end do
  c0 = 5.0_dp + 2.0_dp * exp(-((x - 550.0_dp) / 60.0_dp)**2)   ! hump on a background of 5
  do s = 1, nscheme
    c(:, s) = c0
  end do
  cold_lf = c0
  ! leapfrog needs a second starting level: take one FTCS step
  c(:, 4) = c0 - 0.5_dp * cfl * (cshift(c0, 1) - cshift(c0, -1))

  do n = 1, nt
    c(:, 1) = ftcs(c(:, 1))
    c(:, 2) = upwind(c(:, 2))
    c(:, 3) = lax_friedrichs(c(:, 3))
    if (n > 1) call leapfrog(c(:, 4), cold_lf)
    c(:, 5) = lax_wendroff(c(:, 5))
  end do

  open(newunit=unit, file='output/advection_cfl' // trim(adjustl(fmt_cfl(cfl))) // '.txt', status='replace')
  write(unit, '(a, f6.3, a, i6)') '# cfl =', cfl, '  steps =', nt
  write(unit, '(a)') '# x  initial  ' // names(1) // names(2) // names(3) // names(4) // names(5)
  do i = 1, nx
    write(unit, '(7es16.7e3)') x(i), c0(i), c(i, :)
  end do
  close(unit)

contains

  ! cshift(a, 1)(i) = a(i+1) and cshift(a, -1)(i) = a(i-1), with periodic wrap

  function ftcs(a) result(b)
    real(dp), intent(in) :: a(nx)
    real(dp) :: b(nx)
    b = a - 0.5_dp * cfl * (cshift(a, 1) - cshift(a, -1))
  end function

  function upwind(a) result(b)
    real(dp), intent(in) :: a(nx)
    real(dp) :: b(nx)
    if (u >= 0) then
      b = a - cfl * (a - cshift(a, -1))
    else
      b = a - cfl * (cshift(a, 1) - a)     ! cfl is negative here
    end if
  end function

  function lax_friedrichs(a) result(b)
    real(dp), intent(in) :: a(nx)
    real(dp) :: b(nx)
    b = 0.5_dp * (cshift(a, 1) + cshift(a, -1)) - 0.5_dp * cfl * (cshift(a, 1) - cshift(a, -1))
  end function

  subroutine leapfrog(now, old)
    real(dp), intent(inout) :: now(nx), old(nx)
    real(dp) :: new(nx)
    new = old - cfl * (cshift(now, 1) - cshift(now, -1))
    old = now
    now = new
  end subroutine

  function lax_wendroff(a) result(b)
    real(dp), intent(in) :: a(nx)
    real(dp) :: b(nx)
    b = a - 0.5_dp * cfl * (cshift(a, 1) - cshift(a, -1)) &
          + 0.5_dp * cfl**2 * (cshift(a, 1) - 2 * a + cshift(a, -1))
  end function

  function fmt_cfl(v) result(s)
    real(dp), intent(in) :: v
    character(len=8) :: s
    write(s, '(f4.2)') v
  end function

end program advection_1d
