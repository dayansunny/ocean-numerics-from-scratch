import numpy as np

x=5.6
dx=2

y=2*(x**3)-3*(x**2)+5*x
dy=6*(x**2)-6*x+5
xf=x+dx
xb=x-dx

#forward
z=((2*(xf**3)-3*(xf**2)+5*xf)-y)/dx

#backward
z1=(y-(2*(xb**3)-3*(xb**2)+5*xb))/dx

#centered
z2=((2*(xf**3)-3*(xf**2)+5*xf)-(2*(xb**3)-3*(xb**2)+5*xb))/(2*dx)

print("true = ",dy,"\n","forward = ",z,"\n","backward = ",z1,"\n","centered = ",z2)

"""

Output
true =  159.55999999999997 
 forward =  228.76 
 backward =  106.35999999999999 
 centered =  167.55999999999997
 
"""