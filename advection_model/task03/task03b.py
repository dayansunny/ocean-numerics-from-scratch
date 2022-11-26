import numpy as np
import matplotlib.pyplot as plt

x,p,p0=np.loadtxt("task03b.txt",unpack=True)

plt.plot(x,p)
plt.plot(x,p0)
plt.legend(["t0","tmax"])
plt.title("RUN-2")
plt.show()