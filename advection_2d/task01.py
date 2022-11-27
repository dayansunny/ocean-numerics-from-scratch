import numpy as np

x,y,p=np.loadtxt('IC2(1).txt',unpack=True)
print(x)
dx=x[101]-x[0]
dy=y[1]-y[0]
u=float(input("current velocity,u = "))
v=float(input("current velocity,v = "))

tmax=10
dt=2
nt=int(tmax/dt)

a=u*dt/dx
b=v*dt/dy

p=p.reshape(100,100)
p1=np.copy(p)
p2=np.copy(p)

for n in range(nt):
    for j in range(99):
        for i in range(99):
            p2[i,j]=p1[i,j]-a*0.5*(p1[i,j+1]-p1[i,j-1])-b*0.5*(p1[i+1,j]-p1[i-1,j])
    p1=np.copy(p2)


if u>0 and v==0:
    np.savetxt('run1.txt', np.column_stack(p2) )
elif u<0 and v==0:
    np.savetxt('run2.txt', np.column_stack(p2))
elif u==0 and v>0:
    np.savetxt('run3.txt', np.column_stack(p2))
else:
    np.savetxt('run4.txt', np.column_stack(p2))
