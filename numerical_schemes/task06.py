import matplotlib.pyplot as plt
import numpy as np

f=open("task06.txt","r")
t=[]
c=[]
c1=[]
a=[]
b=[]

for i in range(15):
    txt=f.readline()
    lst=txt.split()
    t.append(float(lst[0]))
    c.append(float(lst[1]))
    c1.append(float(lst[2]))
a=np.array(c)
b=np.array(c1)



er1=np.abs((b-a)/b)*100


plt.subplot(2,1,1)
plt.plot(t,c)
plt.plot(t,c1)
plt.xlabel("TIME (SEC)")
plt.ylabel("CONCENTRATION")
plt.title("PREDICTOR-CORRECTOR")
plt.legend(["Numerical sol ","Analytical sol"])

plt.subplot(2,1,2)
plt.plot(t,er1)
plt.xlabel("TIME (SEC)")
plt.ylabel("ABSOLUTE ERROR")
plt.tight_layout()
plt.show()
