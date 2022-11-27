import numpy as np
import matplotlib.pyplot as plt

p1=np.loadtxt('run1.txt',unpack=True)
p2=np.loadtxt('run2.txt',unpack=True)
p3=np.loadtxt('run3.txt',unpack=True)
p4=np.loadtxt('run4.txt',unpack=True)
x,y,p=np.loadtxt("IC2(1).txt",unpack=True)
x1=np.arange(1,51,0.5)
y1=np.arange(1,51,0.5)

p=p.reshape(100,100)

p0=[p1,p2,p3,p4]
r=[1,2,3,4]
for i in range(len(p0)):
     plt.subplot(1,2,1)
     plt.contourf(x1,y1,p)
     plt.xlabel("X")
     plt.ylabel("Y")
     plt.title("Initial")

     plt.subplot(1,2,2)
     plt.contourf(x1,y1,p0[i])
     plt.xlabel("X")
     plt.ylabel("Y")
     plt.gca().set_title('run-%d'%r[i])
     plt.colorbar()
     plt.show()