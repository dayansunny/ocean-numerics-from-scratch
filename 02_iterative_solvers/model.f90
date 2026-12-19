! 02 - Jacobi, Gauss-Seidel and SOR iteration
!
! Part A: two small linear systems, solved by Jacobi and Gauss-Seidel.
!   2x -  y       = 1          5x - 2y +  z = 5
!    x + 3y       = 11         2x + 6y - 3z = 19
!                               x - 2y + 8z = 4
! Part B: the 2D Laplace equation  d2T/dx2 + d2T/dy2 = 0  on a 5 x 10 grid
!   with fixed (Dirichlet) boundary values, iterated to a tolerance with
!   Jacobi, Gauss-Seidel and successive over-relaxation (SOR).
program iterative_solvers
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  integer, parameter :: ny = 5, nx = 10
  real(dp), parameter :: tol = 1.0e-8_dp
  real(dp) :: a2(2,2), b2(2), a3(3,3), b3(3)
  real(dp) :: tj(ny,nx), tg(ny,nx), ts(ny,nx), omega
  integer :: u, itj, itg, its

  ! ---------------- Part A ----------------
  a2 = reshape([2.0_dp, 1.0_dp, -1.0_dp, 3.0_dp], [2,2])
  b2 = [1.0_dp, 11.0_dp]
  a3 = reshape([5.0_dp, 2.0_dp, 1.0_dp, -2.0_dp, 6.0_dp, -2.0_dp, 1.0_dp, -3.0_dp, 8.0_dp], [3,3])
  b3 = [5.0_dp, 19.0_dp, 4.0_dp]
  open(newunit=u, file='output/systems.txt', status='replace')
  write(u, '(a)') '# system  method  iteration  residual_norm  x(1..n)'
  call iterate_system(a2, b2, 2, u)
  call iterate_system(a3, b3, 3, u)
  close(u)

  ! ---------------- Part B ----------------
  call boundary(tj)
  tg = tj; ts = tj
  omega = 2.0_dp / (1.0_dp + sin(acos(-1.0_dp) / max(nx, ny)))   ! near-optimal SOR factor
  open(newunit=u, file='output/laplace_history.txt', status='replace')
  write(u, '(a)') '# method(1=Jacobi,2=Gauss-Seidel,3=SOR)  iteration  max_change'
  itj = laplace(tj, 1, 1.0_dp, u)
  itg = laplace(tg, 2, 1.0_dp, u)
  its = laplace(ts, 2, omega, u)
  close(u)

  open(newunit=u, file='output/laplace_solution.txt', status='replace')
  write(u, '(a,3i6,f8.4)') '# iterations Jacobi GS SOR, omega:', itj, itg, its, omega
  call write_field(tj, u); call write_field(tg, u); call write_field(ts, u)
  close(u)

contains

  subroutine iterate_system(a, b, n, u)
    integer, intent(in) :: n, u
    real(dp), intent(in) :: a(n,n), b(n)
    real(dp) :: x(n), xnew(n)
    integer :: it, i, method
    do method = 1, 2
      x = 0
      do it = 1, 25
        if (method == 1) then           ! Jacobi: every update uses the old iterate
          do i = 1, n
            xnew(i) = (b(i) - dot_product(a(i,:), x) + a(i,i) * x(i)) / a(i,i)
          end do
          x = xnew
        else                            ! Gauss-Seidel: use new values as soon as they exist
          do i = 1, n
            x(i) = (b(i) - dot_product(a(i,:), x) + a(i,i) * x(i)) / a(i,i)
          end do
        end if
        write(u, '(3i4,4es16.7e3)') n, method, it, norm2(matmul(a, x) - b), [x, (0.0_dp, i = n+1, 3)]   ! padded to 3 columns
      end do
    end do
  end subroutine

  subroutine boundary(t)
    real(dp), intent(out) :: t(ny,nx)
    t = 0
    t(1,:) = 10.0_dp                    ! top edge
    t(ny,:) = 20.0_dp                   ! bottom edge
    t(2:ny-1,1) = [12.0_dp, 15.0_dp, 18.0_dp]   ! left edge
    t(2:ny-1,nx) = [12.0_dp, 15.0_dp, 18.0_dp]  ! right edge
  end subroutine

  ! method 1 = Jacobi, 2 = Gauss-Seidel; omega > 1 turns Gauss-Seidel into SOR
  integer function laplace(t, method, omega, u) result(it)
    real(dp), intent(inout) :: t(ny,nx)
    integer, intent(in) :: method, u
    real(dp), intent(in) :: omega
    real(dp) :: told(ny,nx), avg, change
    integer :: i, j, label
    label = method
    if (omega > 1.0_dp) label = 3
    do it = 1, 10000
      told = t
      change = 0
      do j = 2, nx-1
        do i = 2, ny-1
          if (method == 1) then
            avg = 0.25_dp * (told(i+1,j) + told(i-1,j) + told(i,j+1) + told(i,j-1))
          else
            avg = 0.25_dp * (t(i+1,j) + t(i-1,j) + t(i,j+1) + t(i,j-1))
          end if
          avg = t(i,j) + omega * (avg - t(i,j))
          change = max(change, abs(avg - t(i,j)))
          t(i,j) = avg
        end do
      end do
      write(u, '(2i6,es16.7e3)') label, it, change
      if (change < tol) return
    end do
  end function

  subroutine write_field(t, u)
    real(dp), intent(in) :: t(ny,nx)
    integer, intent(in) :: u
    integer :: i
    do i = 1, ny
      write(u, '(*(f12.6))') t(i,:)
    end do
  end subroutine

end program iterative_solvers
