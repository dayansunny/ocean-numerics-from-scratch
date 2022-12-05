import numpy as np
import matplotlib.pyplot as plt


u=np.loadtxt("sw1d_u.txt",unpack=False)
t=np.arange(0,40.5,0.5)

nt,nx=u.shape

for i in range(nt):
    plt.plot(u[i,:])
    plt.ylim(-2,2)
    txt = "t={}".format(t[i])
    plt.title(txt)
    plt.pause(0.1)
    plt.clf()