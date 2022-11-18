program diffusion_ts1
implicit none
integer,parameter :: nx=15
real::d,dx,tmax,dt,t,a
real,dimension(nx)::x,p0,p
integer::nt,i,j
d=0.5
dx=1.0
tmax=20
dt=1.0
nt=int(tmax/dt)

open(10,file="IC1.txt")
do i=1,nx
	read(10,*)x(i),p0(i)
end do
 close(10)

open(11,file="out.txt")
p=p0
t=0

do i=1,nx
	t=t+dt
	do j=2,nx-1
		a=(d*dt)/(dx**2)
		p(i)=p0(i)+a*(p0(i+1)+p0(i-1)-(2*p0(i)))
	end do
	
	do j=1,nx
		write(11,*)t,x(i),p(i)
	end do
 p0=p
end do
end program
