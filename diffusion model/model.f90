integer nx
parameter(nx=100)
real dcoef, dx, dt,tmax, time,diff
integer nt,i
real x(nx), p0(nx), p(nx)
character*50 icfile

! Model inputs
dcoef = 5
icfile = "IC2.txt"
dx = 10.0
dt = 5
tmax = 500

! Check stability
dtmax =  0.5*dx**2/dcoef
write(*,*)' Maximum value of time step is ', dtmax
if(dt >= dtmax)then
        write(*,*)'Warning !!! Reduce time step.'
        write(*,*)' Maximum value of time step is ', dtmax
        write(*,*)'  Press Enter to continue '
        read(*,*)
endif

! Derived quantities
nt = int(tmax/dt)
write(*,*)'nt = ', nt
write(*,*)'nx = ', nx

! Initial condition
open(10,file=icfile)
do i = 1, nx
  read(10,*)x(i), p0(i)
enddo
close(10)

! Model Run
open(20,file='output.txt')
p = p0
t = 0
do n = 1, nt
  t = t + dt
  do i = 2, nx-1
    diff = ((dt*dcoef)/dx**2)
    p(i) = p0(i) + diff*(p0(i+1)+p0(i-1)-2*p0(i))
  enddo
  ! write(20,100)(p(i), i = 1,nx)
  do i = 1, nx
    write(20,100)t,x(i),p(i)
  enddo

  p0 = p
enddo ! n
100 format(15f8.3)
close(20)
stop
end
