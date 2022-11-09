program nsts1
implicit none
real :: k,c,dt,t,c0,n,x
integer :: i,tmax,nt
k=0.0001
dt=1200
tmax=120000
nt=tmax/dt
c0=100
t=0
open(10,file='output1.txt')
do i=1,nt
	t=t+dt												
	c=c0*exp(-k*t)												
	write(10,11)t,c
end do
11 format(f9.2,1x,f9.2)
end program
