program numerical_solution
implicit none
real :: k,c,dt1,dt2,t,d0,d10,d20,c1,c2,t1
integer :: i,tmax,nt1,nt2
k=0.0001
dt1=1200
dt2=600
tmax=18000
nt1=tmax/dt1
nt2=tmax/dt2
d0=100
d10=100
d20=100

open(10,file='output1.txt')
do i=1,nt1
	t=t+dt1
	c=d0*exp(-k*t)
	c1=d10-(k*dt1*d10)
	d10=c1
	write(10,11)t,c,c1
end do
11 format(f8.2,1x,f8.2,1x,f8.2)

open(20,file='output2.txt')
do i=1,nt2
	t1=t1+dt2
	c=d0*exp(-k*t1)
	c2=d20-(k*dt2*d20)
	d20=c2
	write(20,12)t1,c,c2
end do
12 format(f8.2,1x,f8.2,1x,f8.2)
end program
