import matplotlib.pyplot as plt
import numpy as np

x1=np.arange(1,30,1)
x=np.radians(x1)
x0=np.radians(20)

y=np.cos(x)
m=-np.sin(x0)
y0=np.cos(x0)

c=y0-m*x0
y1=m*x+c

plt.plot(x,y)
plt.plot(x,y1)
plt.show()