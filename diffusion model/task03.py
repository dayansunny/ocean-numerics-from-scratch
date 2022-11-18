import numpy as np

k=0.1   # diffusion coefficient
dt=0.1    # time step
tm=50   # run time
nt=int(tm/dt)
dx=0.5
dy=0.5
cn1=[]
a1=[]
t1=[]
x,y,c=np.loadtxt("IC2.txt",unpack=True)
cn=np.copy(c)
c1=np.copy(c)
t=0
dtmax=(0.5*(dx**2)/k)
if dt>= dtmax:
    print('Warning Reduce dt')


for n in range(nt):

    t=t+dt
    t1.append(t)
    for i in range(1,len(c) - 1):
        for j in range(1,len(c)-1):
            a=(k*dt)/(dx**2)
            b = (k * dt) / (dy ** 2)
            cn[i,j]=c[i,j]+(a*(c[i+1,j]+c[i-1,j]-2*c[i,j]))+(b*(c[i,j+1]+c[i,j-1]-2*c[i,j]))
    c=cn
#np.savetxt("out3.txt",np.column_stack([x,y,c1,c]))
print(c)