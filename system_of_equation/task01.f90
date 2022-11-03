program soets1
implicit none
real :: x0,y0,x,y,x1,y1,x2,y2
integer :: i,n,j,m
n=20
m=10
x0=0
y0=0
x1=0
y1=0
!jacobi method
write(*,*)"jacobi method"
do i=1,n
	x=(1+y0)/2
	y=(11-x0)/3
	y0=y
	x0=x
	write(*,*)x,y
end do
!gauss method
write(*,*)"gauss method"
do j=1,m
	x2=(1+y1)/2
	y2=(11-x2)/3
	y1=y2
	
	write(*,*)x2,y2
end do
end program
