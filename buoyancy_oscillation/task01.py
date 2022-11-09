import matplotlib.pyplot as plt
import numpy as np

f=open("task01.txt","r")
f1=open("task01a.txt","r")
f2=open("task01b.txt","r")
f3=open("task01c.txt","r")
t=[]
w=[]
z=[]
w1=[]
z1=[]
w2=[]
z2=[]
w3=[]
z3=[]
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

    txt2 = f2.readline()
    lst2 = txt2.split()
    wvel2 = lst2[1]
    zd2 = lst2[2]
    w2.append(float(wvel2))
    z2.append(float(zd2))

    txt3 = f3.readline()
    lst3 = txt3.split()
    wvel3 = lst3[1]
    zd3 = lst3[2]
    w3.append(float(wvel3))
    z3.append(float(zd3))

plt.subplot(2,1,1)
plt.plot(t,z1)
plt.plot(t,z2)
plt.plot(t,z3)
plt.xlabel("Time")
plt.ylabel("Depth")
plt.legend(["z0=-20","z0=-70","z0=eqbm depth"])

plt.subplot(2,1,2)
plt.plot(t,w1)
plt.plot(t,w2)
plt.plot(t,w3)
plt.ylim(-.4,0.4)
plt.xlabel("Time")
plt.ylabel("Velocity")
plt.legend(["z0=-20","z0=-70","z0=eqbm depth"])
plt.tight_layout()
plt.show()
