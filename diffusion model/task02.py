import numpy as np

k=5.0   # diffusion coefficient
dt=5.0    # time step
tm=30000   # run time
nt=int(tm/dt)
dx=10.0
cn1=[]
a1=[]
t1=[]
x,c=np.loadtxt("IC2 (1).txt",unpack=True)
cn=np.copy(c)
c1=np.copy(c)
t=0
dtmax=(0.5*(dx**2)/k)
if dt>= dtmax:
    print('Warning Reduce dt')


for j in range(nt):
    t=t+dt
    t1.append(t)
    for i in range(1,len(c) - 1):
        a=(k*dt)/(dx**2)
        cn[i]=c[i]+(a*(c[i+1]+c[i-1]-2*c[i]))
    c=cn
np.savetxt("out2.txt",np.column_stack([x,c1,c]))
