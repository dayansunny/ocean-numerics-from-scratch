import matplotlib.pyplot as plt
import numpy as np

u0,un = np.loadtxt("outu.txt",unpack=True)
v0,vn = np.loadtxt("outv.txt",unpack=True)
us,vs = np.loadtxt("outsur.txt",unpack=True)

z = np.arange(0,-501,-5)
t = np.arange(10,18001,10)
t = t/3600

plt.plot(t,us)
plt.plot(t,vs)
plt.xlabel("Time(h)")
plt.ylabel("Surface Velocities (m/s)")
plt.legend(["u","v"])
plt.show()

plt.subplot(1,2,1)
plt.plot(un,z)
plt.xlabel("u velocity (m/s)")
plt.ylabel("depth(m)")

plt.subplot(1,2,2)
plt.plot(vn,z)
plt.xlabel("v velocity (m/s)")
plt.ylabel("depth(m)")

plt.tight_layout()
plt.show()
