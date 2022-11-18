import numpy as np

k=0.5   # diffusion coefficient
dt=1    # time step
tm=20   # run time
nt=int(tm/dt)
dx=1.0
cn1=[]
a1=[]
t1=[]
x,c1=np.loadtxt("IC1.txt",unpack=True)
cn=np.copy(c1)
c=np.copy(c1)
t=0

for j in range(nt):
    t=t+dt
    t1.append(t)
    for i in range(1,len(cn)-1):
        a=(k*dt)/(dx**2)
        a1.append(a)
        cn[i]=c[i]+(a*(c[i+1]+c[i-1]-(2*c[i])))
    c=cn
np.savetxt("out1.txt",np.column_stack([x,c1,c]))
