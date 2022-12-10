program advection
implicit none
integer,parameter::nx=100,ny=100
real,parameter:: u = -1, v = 1
real::z,t,dt,dtmax,dx,tmax,dy,dpdx,dpdy,k,diff
real,dimension(nx)::x,y
real,dimension(nx,ny)::phi,phi1
integer ::i,j,l,nt

!initial condition
open(11,file='IC2.txt')

!output file
open(22,file='output.txt')

!defining run time 
tmax = 10 !seconds
dt = 2 !seconds
t = 0
k = 0.1
nt = int(tmax/dt)
do i=1,nx
	do j=1,ny
		read(11,*)x(i),y(j),phi(i,j)	
	end do
end do
dx = x(2) - x(1)
dy = y(2) - y(1)
phi1 = phi
do l = 1,nt
	t = t + dt
	do i = 2,nx-1
		do j = 2,ny-1
			if (u.gt.0) then
				dpdx = (phi(i,j+1) - phi(i,j))/(dx)
			elseif (u.lt.0) then
				dpdx = (phi(i,j) - phi(i,j-1))/(dx)
			else 
				dpdx = 0
			end if
			if (v.gt.0) then
				dpdy = (phi(i+1,j) - phi(i,j))/(dy)
			elseif (v.lt.0) then
				dpdy = (phi(i,j) - phi(i-1,j))/(dy)
			else 
				dpdy = 0
			end if
			diff = k*dt*(((phi(i,j+1)+phi(i,j-1)-2*phi(i,j))/dx**2) + ((phi(i+1,j)+phi(i-1,j)-2*phi(i,j))/dy**2))
			phi1(i,j) = phi(i,j) - u*dt*dpdx - v*dt*dpdy + diff
		end do
	end do
	phi = phi1
	do i=1,nx
		do j=1,ny
			write(22,*)t,x(i),y(j),phi(i,j)
		end do
	end do
end do

99 format(f7.3,2x,f7.3,2x,f7.3)
end program
