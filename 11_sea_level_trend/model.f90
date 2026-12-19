! 11 - Linear trend in global mean sea level
!
! Ordinary least-squares fit  y = a + b (x - xbar)  to a time series, with
! the standard error of the slope:
!   b  = sum((x - xbar)(y - ybar)) / sum((x - xbar)^2)
!   se = s / sqrt(sum((x - xbar)^2)),   s^2 = sum(residual^2) / (n - 2)
! (se assumes independent errors; sea-level residuals are autocorrelated,
!  so treat it as a lower bound on the real uncertainty.)
!
! x is centred on its mean before fitting. The 2023 coursework version used
! the un-centred normal equations in single precision; with years near 2000,
! sum(x^2) is ~5e8 and that form loses digits to rounding. It made little
! difference for this short annual series, but centring costs nothing.
!
! Usage: ./model data_file [first_year last_year]
!        data_file columns: year  value  [anything else is ignored]
program sea_level_trend
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  real(dp), allocatable :: x(:), y(:)
  real(dp) :: xbar, ybar, sxx, sxy, b, a, s, se
  character(len=256) :: path, arg
  integer :: n, i, u, ios
  real(dp) :: first, last

  if (command_argument_count() < 1) stop 'usage: ./model data_file [first_year last_year]'
  call get_command_argument(1, path)
  first = -huge(1.0_dp); last = huge(1.0_dp)
  if (command_argument_count() >= 3) then
    call get_command_argument(2, arg); read(arg, *) first
    call get_command_argument(3, arg); read(arg, *) last
  end if
  call read_series(trim(path))

  n = size(x)
  xbar = sum(x) / n
  ybar = sum(y) / n
  sxx = sum((x - xbar)**2)
  sxy = sum((x - xbar) * (y - ybar))
  b = sxy / sxx
  a = ybar
  s = sqrt(sum((y - a - b * (x - xbar))**2) / (n - 2))
  se = s / sqrt(sxx)

  write(arg, '(i4, a, i4)') int(x(1)), '-', int(x(n))
  open(newunit=u, file='output/trend_' // base(path) // '_' // trim(arg) // '.txt', status='replace')
  write(u, '(a, a)') '# file: ', trim(path)
  write(u, '(a, 2f9.2, i6)') '# years, n:', x(1), x(n), n
  write(u, '(a, 2f10.4)') '# slope_per_year, standard_error:', b, se
  write(u, '(a)') '# year  value  fitted'
  do i = 1, n
    write(u, '(3f12.4)') x(i), y(i), a + b * (x(i) - xbar)
  end do
  close(u)
  write(*, '(a, i5, a, i5, a, f8.3, a, f6.3, a)') ' trend', int(x(1)), ' to', int(x(n)), ':', b, ' +/-', se, ' per year'

contains

  subroutine read_series(fname)
    character(len=*), intent(in) :: fname
    character(len=512) :: line
    real(dp) :: xv, yv
    real(dp), allocatable :: xt(:), yt(:)
    integer :: k
    allocate(xt(100000), yt(100000))
    k = 0
    open(newunit=u, file=fname, status='old', action='read')
    do
      read(u, '(a)', iostat=ios) line
      if (ios /= 0) exit
      if (len_trim(line) == 0 .or. line(1:1) == '#') cycle
      read(line, *, iostat=ios) xv, yv
      if (ios /= 0) cycle
      if (xv < first .or. xv > last) cycle
      k = k + 1
      xt(k) = xv; yt(k) = yv
    end do
    close(u)
    if (k < 3) stop 'need at least 3 points'
    x = xt(1:k); y = yt(1:k)
  end subroutine

  function base(p) result(b)
    character(len=*), intent(in) :: p
    character(len=:), allocatable :: b
    integer :: i1, i2
    i1 = index(p, '/', back=.true.) + 1
    i2 = index(p, '.', back=.true.) - 1
    if (i2 < i1) i2 = len_trim(p)
    b = p(i1:i2)
  end function

end program sea_level_trend
