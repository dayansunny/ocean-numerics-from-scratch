import numpy as np
import matplotlib.pyplot as plt


h=np.loadtxt("sw1d_h.txt",unpack=False)
t=np.arange(0,40.5,0.5)

nt,nx=h.shape

for i in range(0,nt):
    plt.plot(h[i,:])
    plt.ylim(2,8)
    txt = "t={}".format(t[i])
    plt.title(txt)
    plt.pause(0.1)
    plt.clf()