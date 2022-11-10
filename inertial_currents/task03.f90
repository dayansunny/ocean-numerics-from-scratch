program inertial_currents_semi_implicit
implicit none
real::f,phi,pi,omega,tmax,dt,u,v,x,y,t,u0,v0,x0,y0
integer::i,nt

pi=3.14
phi=15*pi/180
omega=(2*pi/(24*60*60))
f=2*omega*sin(phi)
tmax=100*60*60
dt=3600
u0=0.5
v0=0.5
x0=0
y0=0

nt=tmax/dt
open(10,file='task03.txt')
do i=1,nt
	t=t+dt
	u=(u0+(dt*f*v0)-((dt**2)*(f**2)*u0*0.25))/(1+((dt**2)*(f**2))*0.25)
	v=v0-(dt*f*((u0*0.5)+(u*0.5)))
	x=x0+u*dt
	y=y0+v*dt
	u0=u
	v0=v
	x0=x
	y0=y

	write(10,*)t,u,v,x,y
end do

end program
