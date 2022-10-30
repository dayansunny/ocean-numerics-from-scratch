program fdats1
implicit none
real :: dydx,x,y

y=2*(x**3)-3*(x**2)+5*x
x=5.6
dydx=6*(x**2)-(6*x)+5
write(*,*)dydx
end program
