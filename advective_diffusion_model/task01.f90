program advdiff_1d
implicit none
integer,parameter :: nx=100
real::u,dx,tmax,dt,t,a,b,k
real,dimension(nx)::x,p0,p,p1
integer::nt,i,j,n

dx=10
dt=1
k=0.001
tmax=40
nt=int(tmax/dt)

open(10,file="IC2.txt")
do i=1,nx
	read(10,*)x(i),p(i)
end do
 close(10)


open(11,file='task01.txt')


write(*,*)"current velocity,u = "
read(*,*)u
p0=p
p1=p

a=u*dt/dx
b=k*dt/(dx**2)

do n=1,nt
	do j=2,nx-2
	 if (u>0) then
		p1(j)=p0(j)-a*(p0(j)-p0(j-1))+b*(p0(j-1)+p0(j+1)-2*p0(j))
	 else
		p1(j)=p0(j)-a*(p0(j+1)-p0(j))+b*(p0(j-1)+p0(j+1)-2*p0(j))
	 end if
	
	end do
 p0=p1
end do


do j=1,nx
	write(11,*)x(j),p(j),p0(j)
end do 
end program
