import matplotlib.pyplot as plt
import numpy as np
u,v,m = np.loadtxt('output.txt',unpack=True,skiprows = 1)
surf_u, surf_v = np.loadtxt("surf_output.txt",unpack=True)
time = np.arange(86400)
time = time/3600
plt.plot(time,surf_u)
plt.plot(time,surf_v)
plt.ylabel("Surface Velocity")
plt.xlabel("Time(Hours)")
plt.legend(['u','v'])
plt.show()