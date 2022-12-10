import matplotlib.pyplot as plt
import numpy as np

p1=np.loadtxt('out.txt',unpack=True)
x,y,p=np.loadtxt("IC2(1).txt",unpack=True)
x1=np.arange(1,51,0.5)
y1=np.arange(1,51,0.5)

p=p.reshape(100,100)


plt.subplot(1,2,1)
plt.contourf(x1,y1,p)
plt.xlabel("X")
plt.ylabel("Y")
plt.title("Initial")

plt.subplot(1,2,2)
plt.contourf(x1,y1,p1)
plt.xlabel("X")
plt.ylabel("Y")
plt.gca().set_title('run-1')
plt.colorbar()
plt.show()