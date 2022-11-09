import matplotlib.pyplot as plt
import numpy as np

t,w,z=np.loadtxt("run.txt",unpack=True)


plt.subplot(2,1,1)
plt.title("Buoyancy oscillation with friction (implicit)")
plt.plot(t,z)
plt.xlabel("Time")
plt.ylabel("Depth")

plt.subplot(2,1,2)
plt.plot(t,w)
plt.xlabel("Time")
plt.ylabel("Velocity")
plt.tight_layout()
plt.show()
