import numpy as np
import matplotlib.pyplot as plt

x,p,p0=np.loadtxt("task07b.txt",unpack=True)

plt.plot(x,p)
plt.plot(x,p0)
plt.legend(["TEST","REAL"])
plt.title("RUN-2")
plt.show()