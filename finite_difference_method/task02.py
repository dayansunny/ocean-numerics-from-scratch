import numpy as np

x=np.radians(20)
dx=np.radians(10)

y=np.cos(x)
dy=-np.sin(x)

xf=x+dx
xb=x-dx

#forward
z=(np.cos(xf)-y)/dx

#backward
z1=(y-np.cos(xb))/dx

#centered
z2=(np.cos(xf)-np.cos(xb))/(2*dx)

print("true = ",dy,"\n","forward = ",z,"\n","backward = ",z1,"\n","centered = ",z2)

"""
Output
true =  -0.3420201433256687 
 forward =  -0.42208206226585987 
 backward =  -0.2584906668741616 
 centered =  -0.34028636457001077
 
"""