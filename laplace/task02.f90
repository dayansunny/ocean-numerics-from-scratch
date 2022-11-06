program laplace_2d
implicit none
integer::i,j,k,nx,ny
real,dimension(5,10)::c,c4,c5,c6,a1,a2,a3,d1,d2,d3
real::c1,c2,c3
open(10,file="task02_jacobi10.txt")
open(11,file="task02_gauss10.txt")
open(12,file="task02_jacobi20.txt")
open(13,file="task02_gauss20.txt")
open(14,file="task02_jacobi50.txt")
open(15,file="task02_gauss50.txt")
nx=10
ny=5
do i=1,ny
	do j=1,nx
	c(i,j)=0
	c(1,j)=10
	c(5,j)=20
	c(2,1)=12
	c(3,1)=15
	c(4,1)=18
	c(2,nx)=12
	c(3,nx)=15
	c(4,nx)=18
	end do
end do
 c4=c
 c5=c
 c6=c
 a1=c
 a2=c
 a3=c
 d1=c
 d2=c
 d3=c

do k=1,10
	do i=2,ny-1
		do j=2,nx-1
		c1=(c4(i+1,j)+c4(i-1,j)+c4(i,j+1)+c4(i,j-1))/4
		a1(i,j)=c1
		d1(i,j)=(d1(i+1,j)+d1(i-1,j)+d1(i,j+1)+d1(i,j-1))/4
		end do
	end do
 c4=a1
end do

do k=1,20
	do i=2,ny-1
		do j=2,nx-1
		c2=(c5(i+1,j)+c5(i-1,j)+c5(i,j+1)+c5(i,j-1))/4
		a2(i,j)=c2
		d2(i,j)=(d2(i+1,j)+d2(i-1,j)+d2(i,j+1)+d2(i,j-1))/4
		end do
	end do
 c5=a2
end do

do k=1,50
	do i=2,ny-1
		do j=2,nx-1
		c3=(c6(i+1,j)+c6(i-1,j)+c6(i,j+1)+c6(i,j-1))/4
		a3(i,j)=c3
		d3(i,j)=(d3(i+1,j)+d3(i-1,j)+d3(i,j+1)+d3(i,j-1))/4
		end do
	end do
 c6=a3
end do

do i=1,ny
	write(10,*)(c4(i,j),j=1,nx)
	write(11,*)(d1(i,j),j=1,nx)
	write(12,*)(c5(i,j),j=1,nx)
	write(13,*)(d2(i,j),j=1,nx)
	write(14,*)(c6(i,j),j=1,nx)
	write(15,*)(d3(i,j),j=1,nx)
end do
end program
	
