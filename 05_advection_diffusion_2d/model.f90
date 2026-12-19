! 05 - Two-dimensional advection-diffusion
!
!   dC/dt + u dC/dx + v dC/dy = K (d2C/dx2 + d2C/dy2)
!
! First-order upwind advection plus FTCS diffusion on a doubly periodic
! 1 km x 1 km domain. A Gaussian patch is released and tracked.
!
! Upwind differencing adds its own "numerical diffusion",
!   K_num = |u| dx (1 - |u| dt/dx) / 2,
! so the patch spreads faster than the physical K alone would allow.
! check.py tests this prediction, which is a good way to see why
! low-order advection schemes smear tracer fronts in ocean models.
program advection_diffusion_2d
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  integer, parameter :: nx = 100, ny = 100
  real(dp), parameter :: dx = 10.0_dp, dy = 10.0_dp
  real(dp), parameter :: u = 1.0_dp, v = 0.5_dp      ! current (m/s)
  real(dp), parameter :: kdiff = 2.0_dp               ! diffusivity (m2/s)
  real(dp), parameter :: dt = 2.0_dp, tmax = 400.0_dp
  real(dp), parameter :: xc = 300.0_dp, yc = 300.0_dp, s0 = 50.0_dp
  real(dp) :: x(nx), y(ny), c(nx, ny), cx, cy, r, stab
  integer :: i, j, n, nt, unit

  cx = u * dt / dx
  cy = v * dt / dy
  r = kdiff * dt / dx**2
  stab = abs(cx) + abs(cy) + 4 * r
  write(*, '(a, 3f7.3, a, f6.3, a)') ' Cx, Cy, r =', cx, cy, r, '   (Cx + Cy + 4r =', stab, ', must be <= 1)'
  if (stab > 1) stop 'time step too large'
  nt = nint(tmax / dt)

  do i = 1, nx
    x(i) = (i - 0.5_dp) * dx
  end do
  do j = 1, ny
    y(j) = (j - 0.5_dp) * dy
  end do
  do j = 1, ny
    c(:, j) = exp(-((x - xc)**2 + (y(j) - yc)**2) / (2 * s0**2))
  end do
  call dump(0)

  do n = 1, nt
    c = c - advect(c) + diffuse(c)
    if (mod(n, nt / 2) == 0) call dump(n)
  end do

contains

  ! Upwind differences; shifting along dim 1 is x, dim 2 is y (periodic)
  function advect(a) result(b)
    real(dp), intent(in) :: a(nx, ny)
    real(dp) :: b(nx, ny)
    if (u >= 0) then
      b = cx * (a - cshift(a, -1, 1))
    else
      b = cx * (cshift(a, 1, 1) - a)
    end if
    if (v >= 0) then
      b = b + cy * (a - cshift(a, -1, 2))
    else
      b = b + cy * (cshift(a, 1, 2) - a)
    end if
  end function

  function diffuse(a) result(b)
    real(dp), intent(in) :: a(nx, ny)
    real(dp) :: b(nx, ny)
    b = r * (cshift(a, 1, 1) + cshift(a, -1, 1) + cshift(a, 1, 2) + cshift(a, -1, 2) - 4 * a)
  end function

  subroutine dump(n)
    integer, intent(in) :: n
    character(len=40) :: fname
    write(fname, '(a, i4.4, a)') 'output/field_', n, '.txt'
    open(newunit=unit, file=fname, status='replace')
    write(unit, '(a, f8.1, a, 3es14.5e3)') '# t =', n * dt, '   u v K =', u, v, kdiff
    do j = 1, ny
      write(unit, '(*(es13.5e3))') c(:, j)
    end do
    close(unit)
  end subroutine

end program advection_diffusion_2d
