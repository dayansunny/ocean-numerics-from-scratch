program trendsl
real, dimension(130) :: year,sl
real :: a,b,d
integer :: m,i
m=130
open(10,file='CSIRO_Recons_gmsl_yr_2011.txt')
do i=1,130
read(10,*)year(i),sl(i)
enddo
 close (10)
call Least_Square(m,year,sl,a,b,d)
write(*,*)a,b
open(11,file='fit.txt')
do i=1,130
write(11,*)year(i),a+b*year(i)
enddo
 close(11)
end program
include 'lsquare.f90'
