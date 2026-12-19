! 10 - Slab mixed-layer SST model
!
!   dT/dt = Q(t) / (rho cp h)
!
! The simplest model of how surface heat fluxes change sea surface
! temperature: a well-mixed layer of fixed depth h, no advection, no
! entrainment. Q is the net surface heat flux (W/m2, positive into the ocean).
!
! Default forcing is idealised so the answer is known exactly:
!   Q(t) = Qm + Qa sin(2 pi t / 1 day)     (daily cycle plus a net gain)
! Steps hourly with forward Euler and with Heun (predictor-corrector).
!
! Usage: ./model                 idealised forcing, 31 days
!        ./model forcing.txt     your own hourly flux file: columns t(days) Q(W/m2)
program mixed_layer_sst
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  real(dp), parameter :: pi = acos(-1.0_dp)
  real(dp), parameter :: rho = 1025.0_dp, cp = 4000.0_dp, h = 10.0_dp
  real(dp), parameter :: t0 = 28.0_dp                     ! initial SST (deg C)
  real(dp), parameter :: qm = 50.0_dp, qa = 400.0_dp      ! W/m2
  real(dp), parameter :: day = 86400.0_dp
  real(dp), allocatable :: time(:), q(:)
  real(dp) :: dt, te, th, tex
  character(len=256) :: fname
  integer :: n, nt, unit, ios
  logical :: own

  own = command_argument_count() > 0
  if (own) then
    call get_command_argument(1, fname)
    call read_forcing(trim(fname))
  else
    nt = 31 * 24
    allocate(time(0:nt), q(0:nt))
    do n = 0, nt
      time(n) = n * 3600.0_dp
      q(n) = flux(time(n))
    end do
  end if

  te = t0; th = t0
  open(newunit=unit, file='output/sst.txt', status='replace')
  write(unit, '(a, f5.1, a)') '# mixed layer depth h =', h, ' m'
  write(unit, '(a)') '# t(days)  Q(W/m2)  T_euler  T_heun  T_exact(-999 if forcing from file)'
  write(unit, '(5es15.6e3)') 0.0_dp, q(0), te, th, merge(-999.0_dp, t0, own)
  do n = 1, nt
    dt = time(n) - time(n-1)
    te = te + dt * q(n-1) / (rho * cp * h)                   ! forward Euler
    ! Heun (predictor-corrector). Q does not depend on T here, so the
    ! corrector reduces to averaging the flux at the two ends of the step.
    th = th + 0.5_dp * dt * (q(n-1) + q(n)) / (rho * cp * h)
    if (own) then
      tex = -999.0_dp
    else
      tex = t0 + (qm * time(n) - qa * day / (2 * pi) * (cos(2 * pi * time(n) / day) - 1)) / (rho * cp * h)
    end if
    write(unit, '(5es15.6e3)') time(n) / day, q(n), te, th, tex
  end do
  close(unit)

contains

  pure real(dp) function flux(t)
    real(dp), intent(in) :: t
    flux = qm + qa * sin(2 * pi * t / day)
  end function

  subroutine read_forcing(path)
    character(len=*), intent(in) :: path
    real(dp) :: a, b
    integer :: u, count
    open(newunit=u, file=path, status='old', action='read')
    count = 0
    do
      read(u, *, iostat=ios) a, b
      if (ios /= 0) exit
      count = count + 1
    end do
    rewind(u)
    nt = count - 1
    allocate(time(0:nt), q(0:nt))
    do n = 0, nt
      read(u, *) time(n), q(n)
    end do
    close(u)
    time = time * day
  end subroutine

end program mixed_layer_sst
