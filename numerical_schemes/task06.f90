program nsts6
implicit none
real :: k,c,dt,t,c0,c01,c1,n,x,d0,d1
integer :: i,tmax,nt
k=0.0001
dt=1200
tmax=120000
nt=tmax/dt
c0=100
c01=100
d0=100
t=0
open(10,file='task06.txt')
do i=1,nt
	t=t+dt	
	d1=d0*exp(-k*t)									
	c=c0-(k*dt*c0)
	c1=c0-(k*dt*c)
	c0=c
	c=c1										
	write(10,11)t,c1,d1
end do
11 format(f9.2,1x,f9.2,1x,f9.2,1x,f9.2)
end program
