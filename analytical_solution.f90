program analytical_solution
implicit none
real :: k,c,dt,t,d0
integer :: i,tmax,nt
k=0.0001
dt=1200
tmax=18000
nt=tmax/dt
d0=100
open(10,file='output.txt')
do i=1,nt
	t=t+dt
	c=d0*exp(-k*t)
	write(10,11)t,c
end do
11 format(f8.2,1x,f8.2)
end program
