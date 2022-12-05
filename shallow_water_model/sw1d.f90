program shallow_water_1d
implicit none
integer,parameter :: nx=100
real::g,dx,tmax,dt,t,a,b
real,dimension(nx)::x,u0,u,u1,h,h0,h1
integer::nt,i,j,n,c

g=9.8
dt=1
dx=10
tmax=40
!h0=0

nt=int(tmax/dt)

open(10,file='IC2.txt')
do i=1,nx
	read(10,*)x(i),h(i)
	u(i)=0
end do
 close(10)

open(11,file='sw1d_u.txt')
open(12,file='sw1d_h.txt')
h0=h
h1=h
u0=u
u1=u
t=0
a=0.5*(g*dt/dx)
b=0.5*(dt/dx)

do n=1,nt
	t=t+dt
	do j=2,nx-1
		u1(j)=u0(j)-a*(h0(j+1)-h0(j-1))
		u0=u1
	end do
	write(11,*)(u1(c),c=1,100)
	do i=2,nx-1
		h1(i)=h0(i)-b*(u1(i+1)*h0(i+1)-u1(i-1)*h0(i-1))
		h0=h1
	end do
	write(12,*)(h1(c),c=1,100)	
end do

end program
