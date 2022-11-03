program soets2
implicit none
real :: x0,y0,z0,x,y,z,x1,y1,z1,x2,y2,z2
integer :: i,n,j,m
n=15
m=10
x0=0
y0=0
z0=0
x1=0
y1=0
z1=0
!jacobi method
write(*,*)"jacobi method"
do i=1,n
	x=(5-z0+(2*y0))/5
	y=(19+(3*z0)-(2*x0))/6
	z=(4-x0+(2*y0))/8
	y0=y
	x0=x
	z0=z
	write(*,*)x,y,z
end do
!gauss method
write(*,*)"gauss method"
do j=1,m
	x2=(5-z1+(2*y1))/5
	y2=(19+(3*z1)-(2*x2))/6
	z2=(4-x2+(2*y2))/8
	y1=y2
	z1=z2
	
	write(*,*)x2,y2,z2
end do
end program
