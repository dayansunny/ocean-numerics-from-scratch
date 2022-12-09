program sst_model
implicit none
integer,parameter :: nx=744
real::dx,tmax,dt,t,rho,cp,h,t1,t2
real,dimension(nx)::x,x1,p0,p,p1,p2,p3,q,t0
integer::nt,i,j,n

 rho=1025
 cp=4000
 h=10
 dt=3600
 tmax=30*24*60*60
 nt=int(tmax/dt)

open(10,file="flux.txt")
do i=1,nx
	read(10,*)x(i),p0(i),p1(i),p2(i),p3(i)
	q(i)=p0(i)+p1(i)+p2(i)+p3(i)
end do
 close(10)

open(11,file="sst.txt")
do i=1,nx
	read(11,*)x1(i),t0(i)

end do
t1=t0(1) 


t=0
open(13,file="sst_model.txt")

do i=1,nx
	t2=t1+dt*q(i)/(rho*cp*h)
	t1=t2
	write(13,*)t1
end do


!do i=1,nx	
	!write(13,*)t0(i),t2(i)
!end do


end program
