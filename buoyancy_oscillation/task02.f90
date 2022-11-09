program buoyancy_oscillation_ts2
implicit none
real::zm,l,rho0,rhoob,dt,tmax,rhob,g,t,drdz,z01,z02,rhoa1,rhoa2,zn1,zn2,w01,w02,wn1,wn2,r
integer::i,nt
zm=100		 !depth
l=1		 !level thickness
rho0=1025  	 !surface density
rhoob=1025.4	 !object density
rhob=1026	 !bottom density
dt=10		 !time step
tmax=10800	 !run time
g=9.8		 !acceleration due to gravity
r=0.001		 !friction coefficient
nt=tmax/dt

!initial condition for w and z
w01=0
w02=0
z01=-20
z02=-70

!taylor series for ambient density
drdz=((rhob-rho0)/zm)

open(10,file="task02a.txt")
open(11,file="task02b.txt")
t=0
do i=1,nt
	t=t+dt
	rhoa1=rho0+(abs(z01)*(drdz))
	wn1=(w01-(g*dt*((rhoob-rhoa1)/rhoob)))/(1+(r*dt))
	zn1=z01+(wn1*dt)
	w01=wn1
	z01=zn1
	
	write(10,*)t,wn1,zn1
	
	rhoa2=rho0+(abs(z02)*(drdz))
	wn2=(w02-(g*dt*((rhoob-rhoa2)/rhoob)))/(1+(r*dt))
	zn2=z02+(wn2*dt)
	w02=wn2
	z02=zn2
	
	write(11,*)t,wn2,zn2
	
end do
!write(*,*)ze
end program
