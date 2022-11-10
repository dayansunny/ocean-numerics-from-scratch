import matplotlib.pyplot as plt
import numpy as np

t,u,v,x,y=np.loadtxt("task01.txt",unpack=True)

plt.subplot(2,1,1)
plt.plot(t,u)
plt.plot(t,v)
plt.xlabel('TIME (SEC)')
plt.ylabel("VELOCITY")
plt.legend(["U","V"])
plt.title("Time series of U and V")

plt.subplot(2,1,2)
plt.plot(x,y)
plt.xlabel("X")
plt.ylabel("Y")
plt.title("Trajectory")
plt.tight_layout()
plt.show()