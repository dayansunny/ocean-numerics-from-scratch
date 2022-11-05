program task1
implicit none
real :: x,x1,dx,ya,y1,y2,y3,ts,yb,er
x1=3
dx=2
ya=(5*(x1**3))-(6*(x1**2))+(2*x1)-8
y1=(15*(x1**2))-(12*x1)+2
y2=(30*x1)-12
y3=30
ts=ya+(dx*y1)+(((dx**2)/2)*y2)+(((dx**3)/6)*y3)
yb=(5*((x1+dx)**3))-(6*((x1+dx)**2))+(2*(x1+dx))-8

er=abs(yb-ts)
write(*,*)"TRUE VALUE : ",yb
write(*,*)"TAYLOR SERIES VALUE : ",ts
write(*,*)"ABSOLUTE ERROR : ",er
end program

! TRUE VALUE :    477.000000    
! TAYLOR SERIES VALUE :    477.000000    
! ABSOLUTE ERROR :    0.00000000   
