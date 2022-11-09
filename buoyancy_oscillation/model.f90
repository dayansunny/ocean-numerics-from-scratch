program buoyancy_oscillation_ts2nw
implicit none
real::zm,l,rho0,rhoob,dt,tmax,rhob,g,t,drdz,z0,rhoa1,zn1,w01,wn1,r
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

write(*,*)"Enter z0 = "
read(*,*)z0

!taylor series for ambient density
drdz=((rhob-rho0)/zm)

open(10,file="run.txt")

t=0
do i=1,nt
	t=t+dt
	rhoa1=rho0+(abs(z0)*(drdz))
	wn1=(w01-(g*dt*((rhoob-rhoa1)/rhoob)))/(1+(r*dt))
	zn1=z0+(wn1*dt)
	w01=wn1
	z0=zn1
	
	write(10,*)t,wn1,zn1
	
end do

end program
