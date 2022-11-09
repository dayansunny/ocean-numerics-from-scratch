program nsts7
implicit none
real :: k,c,dt,t,c0,c1,d0,d1
integer :: i,tmax,nt
k=0.0001
dt=1200
tmax=120000
nt=tmax/dt
c0=100
d0=100
t=0
c1=c0*exp(-k*dt)
open(10,file='task07.txt')
do i=1,nt
	t=t+dt	
	d1=d0*exp(-k*t)									
	c=c0-(2*dt*k*c1)
	c0=c1
	c1=c		
	write(10,11)t,c,d1							
	
end do
11 format(f9.2,1x,f9.2,1x,f9.2,1x,f9.2)
end program
