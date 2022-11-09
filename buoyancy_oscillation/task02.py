import matplotlib.pyplot as plt
import numpy as np


f=open("task02a.txt","r")
f1=open("task02b.txt","r")

t=[]
w=[]
z=[]
w1=[]
z1=[]

for i in range(1080):
    txt=f.readline()
    lst=txt.split()
    tim=lst[0]
    wvel=lst[1]
    zd=lst[2]
    t.append(float(tim))
    w.append(float(wvel))
    z.append(float(zd))

    txt1 = f1.readline()
    lst1 = txt1.split()
    wvel1 = lst1[1]
    zd1 = lst1[2]
    w1.append(float(wvel1))
    z1.append(float(zd1))

plt.subplot(2,1,1)
plt.title("Buoyancy oscillation with friction (implicit)")
plt.plot(t,z)
plt.plot(t,z1)
plt.xlabel("Time")
plt.ylabel("Depth")
plt.legend(["z0=-20","z0=-70"])

plt.subplot(2,1,2)
plt.plot(t,w)
plt.plot(t,w1)
plt.ylim(-.4,0.4)
plt.xlabel("Time")
plt.ylabel("Velocity")
plt.legend(["z0=-20","z0=-70"])
plt.tight_layout()
plt.show()
