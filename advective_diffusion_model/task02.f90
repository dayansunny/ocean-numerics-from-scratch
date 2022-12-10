program advdiff_2d
implicit none
integer,parameter :: nx=100,ny=100
real::u,dx,tmax,dt,t,a,b,c,d,k,dpdx,dpdy
real,dimension(nx)::x,y
real,dimension(nx,ny)::p0,p,p1
integer::nt,i,j,n

dx=0.5
dy=0.5
dt=1
k=0.001
tmax=40
nt=int(tmax/dt)

open(10,file="IC2(1).txt")
do i=1,nx
	read(10,*)x(i),y(i),p(i)
end do
 close(10)


open(11,file='task02.txt')


write(*,*)"current velocity,u = "
read(*,*)u
write(*,*)"current velocity,v = "
read(*,*)v
 p0=p
 p1=p
 a=u*dt/dx
 b=v*dt/dy
 c=k*dt/(dx**2)
 d=k*dt/(dy**2)
do n=1,nt
	t=t+dt
	do i=2,nx-2
		do j=2,nx-2
		 if (u>0) then
			dpdx=p0(i,j)-p0(i,j-1)
		 else if (u<0) then
		 	dpdx=p0(i,j+1)-p0(i,j)
		 else 
		 	dpdx=0
		 end if
		 
		 if (v>0) then
		 	dpdy=p0(i,j)-p0(i-1,j)
		 else if (v<0) then
		 	dpdy=p0(i+1,j)-p0(i,j)
		 else
		 	dpdy=0

		 end if
			p1(i,j)=p0(i,j)-a*dpdx-b*dpdx+c*(p0(i,j-1)+p0(i,j+1)-2*p0(i,j))+d*(p0(i-1,j)+p0(i+1,j)-2*p0(i,j))
		end do
	end do
	p0=p1
	do j=1,nx
		write(11,*)x(j),p(j),p0(j)
	end do 
end do


 
end program
