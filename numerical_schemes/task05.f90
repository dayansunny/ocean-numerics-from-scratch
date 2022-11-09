program nsts5
implicit none
real :: k,c,dt,t,c0,c01,c1,n,x,d0,d1,a1,a2
integer :: i,tmax,nt
k=0.0001
dt=1200
tmax=120000
a1=0.3
a2=0.7
nt=tmax/dt
c0=100
c01=100
d0=100
t=0
open(10,file='task05.txt')
do i=1,nt
	t=t+dt	
	d1=d0*exp(-k*t)									
	c=c0*(1-(a1*k*dt))/(1+(a1*k*dt))
	c0=c
	c1=c01*(1-(a2*k*dt))/(1+(a2*k*dt))	
	c01=c1											
	write(10,11)t,c,d1,c1
end do
11 format(f9.2,1x,f9.2,1x,f9.2,1x,f9.2)
end program
