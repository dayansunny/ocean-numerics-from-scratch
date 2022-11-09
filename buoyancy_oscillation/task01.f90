program buoyancy_oscillation_ts1
implicit none
real::zm,l,rho0,rhoob,dt,tmax,w0,z0,rhob,j,g,zn,t,drdz,z01,z02,rhoa1,rhoa2,rhoa3,zn1,zn2,zn3,w01,w02,w03,wn1,wn2,wn3,z03
integer::i,nt
!real,dimension(100)::zi,rhoa,wn
real::zi,rhoa,wn
zm=100		 !depth
l=1		 !level thickness
rho0=1025  	 !surface density
rhoob=1025.4	 !object density
rhob=1026	 !bottom density
dt=10		 !time step
tmax=10800	 !run time
g=9.8
nt=tmax/dt

!initial condition for w and z
w0=0
w01=0
w02=0
z0=-80
z01=-20
z02=-70

!taylor series for ambient density
drdz=((rhob-rho0)/zm)
!equillibrium depth
z03=-(rhoob-rho0)/(drdz)
open(9,file="task01.txt")
open(10,file="task01a.txt")
open(11,file="task01b.txt")
open(12,file="task01c.txt")
t=0
do i=1,nt
	rhoa=rho0+(abs(z0)*(drdz))
	t=t+dt
	wn=w0-(g*dt*((rhoob-rhoa)/rhoob))
	zn=z0+(wn*dt)
	w0=wn
	z0=zn
	
	write(9,*)t,wn,zn
	
	rhoa1=rho0+(abs(z01)*(drdz))
	wn1=w01-(g*dt*((rhoob-rhoa1)/rhoob))
	zn1=z01+(wn1*dt)
	w01=wn1
	z01=zn1
	
	write(10,*)t,wn1,zn1
	
	rhoa2=rho0+(abs(z02)*(drdz))
	wn2=w02-(g*dt*((rhoob-rhoa2)/rhoob))
	zn2=z02+(wn2*dt)
	w02=wn2
	z02=zn2
	
	write(11,*)t,wn2,zn2
	
	rhoa3=rho0+(abs(z03)*(drdz))
	wn3=w03-(g*dt*((rhoob-rhoa3)/rhoob))
	zn3=z03+(wn3*dt)
	!w03=wn3
	!z03=zn3
	
	write(12,*)t,wn3,zn3
end do
!write(*,*)ze
end program
