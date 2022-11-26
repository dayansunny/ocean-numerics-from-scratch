import numpy as np
import matplotlib.pyplot as plt

x,p,p0=np.loadtxt("task05a.txt",unpack=True)

plt.plot(x,p)
plt.plot(x,p0)
plt.legend(["t0","tmax"])
plt.title("RUN-1")
plt.show()