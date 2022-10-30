import matplotlib.pyplot as plt
import numpy as np

x=np.arange(1,20,1)
x0=5

y=(x**2)+3
m=2*x0
y0=(x0**2)+3

c=y0-m*x0
y1=m*x+c

plt.plot(x,y)
plt.plot(x,y1)
plt.show()