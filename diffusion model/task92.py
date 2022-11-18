import matplotlib.pyplot as plt
import numpy as np

x, c = np.loadtxt('IC2 (1).txt', unpack=True)


# c = np.array(f[1])

runt = 30000
dt = 5
k = 5
n = runt / dt
dx = 10
a = []
# plt.plot(x,c)
# plt.show()

t = 0
c1 = []
time = []
c1=np.copy(c)
cn = np.copy(c)
dtmax=(0.5*(dx**2)/k)
if dt>= dtmax:
    print('Warning Reduce dt')



for i in range(int(n)):
    t = t + dt
    time.append(t)
    for j in range(1, len(c) - 1):
        s = (k * dt) / (dx ** 2)
        cn[j] = c[j] + (s * (c[j + 1] + c[j - 1] - 2 * c[j]))
    c = cn

#np.savetxt('output92a.txt',np.column_stack([x,c1,c]))
print(c)
plt.plot(x,c1)
plt.plot(x,c)
plt.legend(['Real','Test'])
plt.show()