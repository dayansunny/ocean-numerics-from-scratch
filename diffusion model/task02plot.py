import matplotlib.pyplot as plt
import numpy as np

x,c1,c=np.loadtxt("out2.txt",unpack=True)
plt.plot(x,c1)
plt.plot(x,c)
plt.legend(['REAL','TEST'])
plt.show()