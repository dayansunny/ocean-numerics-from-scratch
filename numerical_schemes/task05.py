import matplotlib.pyplot as plt
import numpy as np

f=open("task05.txt","r")
t=[]
c=[]
c1=[]
c2=[]
a=[]
b=[]
d=[]

for i in range(15):
    txt=f.readline()
    lst=txt.split()
    t.append(float(lst[0]))
    c.append(float(lst[1]))
    c1.append(float(lst[2]))
    c2.append(float(lst[3]))
a=np.array(c)
b=np.array(c1)
d=np.array(c2)



er1=np.abs((b-a)/b)*100
er2=np.abs((b-d)/b)*100

plt.subplot(2,1,1)
plt.plot(t,c)
plt.plot(t,c2)
plt.plot(t,c1)
plt.xlabel("TIME (SEC)")
plt.ylabel("CONCENTRATION")
plt.title("HYBRID SCHEME")
plt.legend(["Numerical sol (alpha=0.3)","Numerical sol (alpha=0.7)","Analytical sol"])

plt.subplot(2,1,2)
plt.plot(t,er1)
plt.plot(t,er2)
plt.xlabel("TIME (SEC)")
plt.ylabel("ABSOLUTE ERROR")
plt.legend(["ALPHA = 0.3","ALPHA = 0.7"])
plt.tight_layout()
plt.show()
