program task2
implicit none
real :: x1,dx,ya,y1,y2,y3,ts,yb,er
real,parameter :: pi=3.14
x1=(10*pi/180)
dx=(5*pi/180)
ya=cos(x1)
y1=-sin(x1)
y2=-cos(x1)
y3=sin(x1)
ts=ya+(dx*y1)+(((dx**2)/2)*y2)+(((dx**3)/6)*y3)
yb=cos(x1+dx)

er=abs(yb-ts)
write(*,*)"TRUE VALUE : ",yb
write(*,*)"TAYLOR SERIES VALUE : ",ts
write(*,*)"ABSOLUTE ERROR : ",er
end program

! TRUE VALUE :   0.965960145    
! TAYLOR SERIES VALUE :   0.965957761    
! ABSOLUTE ERROR :    2.38418579E-06

  
