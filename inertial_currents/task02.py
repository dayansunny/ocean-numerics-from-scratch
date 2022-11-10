import matplotlib.pyplot as plt
import numpy as np

t,u,v,x,y=np.loadtxt("task02.txt",unpack=True)


plt.plot(t,u)
plt.plot(t,v)
plt.xlabel('TIME (SEC)')
plt.ylabel("VELOCITY")
plt.legend(["U","V"])
plt.title("Time series of U and V")
plt.show()

plt.plot(x,y)
plt.plot(x[0],y[0],marker='o')
plt.xlabel("X")
plt.ylabel("Y")
plt.title("Trajectory")
plt.tight_layout()
plt.show()
