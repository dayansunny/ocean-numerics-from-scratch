import numpy as np
import matplotlib.pyplot as plt

sst=np.loadtxt("sst_model.txt",unpack=True)
tim,temp=np.loadtxt("sst.txt",unpack=True)

plt.plot(tim,temp)
plt.plot(tim,sst)
plt.xlabel("Time")
plt.ylabel("Temperature")
plt.title("SST Model")
plt.legend(["t=t0","t=tmax"])
plt.show()