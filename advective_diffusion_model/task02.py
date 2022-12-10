import numpy as np

x,y,p=np.loadtxt('IC2(1).txt',unpack=True)
dx=x[101]-x[0]
dy=y[1]-y[0]
u=float(input("current velocity,u = "))
v=float(input("current velocity,v = "))
k=0.001
tmax=40
dt=2
nt=int(tmax/dt)

a=u*dt/dx
b=v*dt/dy
c=k*dt/(dx**2)
d=k*dt/(dy**2)

p=p.reshape(100,100)
p1=np.copy(p)
p2=np.copy(p)

for n in range(nt):
    for j in range(99):
        for i in range(99):
            if u>0:
                dpdx=p1[i,j]-p1[i,j-1]
            elif u<0:
                dpdx=p1[i,j+1]-p1[i,j]
            else:
                dpdx=0
            if v>0:
                dpdy=p1[i,j]-p1[i-1,j]
            elif u<0:
                dpdy=p1[i+1,j]-p1[i,j]
            else:
                dpdy=0
            p2[i,j]=p1[i,j]-a*dpdx-b*dpdy+c*(p1[i,j-1]+p1[i,j+1]-2*p1[i,j])+d*(p1[i-1,j]+p1[i+1,j]-2*p1[i,j])
    p1=np.copy(p2)
np.savetxt('out.txt', np.column_stack(p2) )
