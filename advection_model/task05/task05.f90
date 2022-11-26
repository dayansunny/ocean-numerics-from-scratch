program advection_tsk5
implicit none
integer,parameter :: nx=100
real::u,dx,tmax,dt,t,a
real,dimension(nx)::x,p0,p,p1,p2
integer::nt,i,j

tmax=40
dx=10
dt=5
write(*,*)"current velocity,u = "
read(*,*)u

!write(*,*)"time step,dt = "
!read(*,*)dt

nt=int(tmax/dt)

open(10,file="IC2.txt")
do i=1,nx
	read(10,*)x(i),p0(i)
end do
 close(10)
 
open(11,file="task05.txt")
p=p0
t=0
p1=p0
p2=p0
a=(u*dt)/(dx)

do i=2,nx-1
	p1(i)=p0(i)-a*(p0(i+1)-p0(i-1))*0.5
end do 

do i=1,nt
	t=t+dt
	do j=2,nx-1
		p(j)=p0(j)-a*(p1(j+1)-p1(j-1))
	end do
 	p0=p1
 	p1=p

end do

do j=1,nx
	write(11,*)x(j),p(j),p2(j)
end do

end program
