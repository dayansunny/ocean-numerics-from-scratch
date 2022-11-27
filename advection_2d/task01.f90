program advection_2d_ts1
implicit none
integer,parameter :: nx=10000,n=100
real::u,v,dx,dy,tmax,dt,t,a,b
real,dimension(nx)::x,y
real,dimension(n,n)::p0,p1,
integer::nt,i,j,k

tmax=40
dx=10
dy=10
dt=5
write(*,*)"current velocity,u = "
read(*,*)u
write(*,*)"current velocity,v = "
read(*,*)v

!write(*,*)"time step,dt = "
!read(*,*)dt

nt=int(tmax/dt)

open(10,file="IC2(1).txt")
do i=1,nx
	read(10,*)x(i),y(i),p0(i)
end do
 close(10)
 
open(11,file="task01.txt")
p=p0
t=0
p1=p0
p2=p0
p3=p0
a=(u*dt)/(dx)
b=(v*dt)/(dy)
 

do k=1,nt
	t=t+dt
	do i=2,nx-1
		do j=2,nx-1
			p(i,j)=p0(i,j)-a*0.5*(p0(i,j+1)-p0(i,j-1))-b*0.5*(p0(i+1,j)-p0(i-1,j))
		end do
		
	end do
 	p0=p
 	

end do

do i=1,nx
	write(11,*)(p0(i,j),j=1,nx)
end do

end program
