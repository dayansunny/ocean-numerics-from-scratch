program laplace
implicit none
integer :: i,nx,j,k
real, dimension(10)::c,c4,c5,c6,d1,d2,d3,a1,a2,a3
real::c1,c2,c3
open(10,file='task01_jacobi.txt')
open(11,file='task01_gauss.txt')
nx=10
do i=1,nx
	c(i)=0
	c(1)=20
	c(nx)=10
end do
 a1=c
 a2=c
 a3=c
 c4=c
 c5=c
 c6=c
 d1=c
 d2=c
 d3=c

do k=1,10
	do j=2,nx-1	
		c1=0.5*(c4(j+1)+c4(j-1))
		a1(j)=c1
		d1(j)=0.5*(d1(j+1)+d1(j-1))
	end do
 c4=a1
end do

do k=1,20
	do j=2,nx-1	
		c2=0.5*(c5(j+1)+c5(j-1))
		a2(j)=c2
		d2(j)=0.5*(d2(j+1)+d2(j-1))
	end do
 c5=a2
end do

do k=1,50
	do j=2,nx-1	
		c3=0.5*(c6(j+1)+c6(j-1))
		a3(j)=c3
		d3(j)=0.5*(d3(j+1)+d3(j-1))
	end do
 c6=a3
end do

do j=1,nx
	write(10,99) c4(j),c5(j),c6(j)
	write(11,100) d1(j),d2(j),d3(j)
end do
99 format (f6.2,1x,f6.2,1x,f6.2)
100 format (f6.2,1x,f6.2,1x,f6.2)
end program
