import matplotlib.pyplot as plt
import numpy as  np

x,p,p0=np.loadtxt("task01a.txt",unpack=True)

plt.plot(x,p)
plt.plot(x,p0)
plt.xlabel("X")
plt.ylabel("Temperature")
plt.legend(["t0","tmax"])
plt.title("Advection Diffusion (+ve u)")
plt.show()