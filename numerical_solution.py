import matplotlib.pyplot as plt
import numpy as np

f=open('output1.txt','r')
d=open('output2.txt','r')

t1=[]
t2=[]
c1a=[]
c1n=[]
c2a=[]
c2n=[]

for i in range(15):
    txt1=f.readline()
    lst1=txt1.split()
    t1.append(float(lst1[0]))
    c1a.append(float(lst1[1]))
    c1n.append(float(lst1[2]))

for i in range(30):
    txt2=d.readline()
    lst2=txt2.split()
    t2.append(float(lst2[0]))
    c2a.append(float(lst2[1]))
    c2n.append(float(lst2[2]))

m=np.array(c1a)
n=np.array(c1n)
o=np.array(c2a)
p=np.array(c2n)

er1=abs(((m-n)/m)*100)
er2=abs(((o-p)/o)*100)

plt.subplot(2,1,1)
plt.plot(t1,c1a)
plt.plot(t1,c1n)
plt.plot(t2,c2a)
plt.plot(t2,c2n)
plt.xlabel('TIME (SEC)')
plt.ylabel("CONCENTRATION")
plt.legend(["ANALYTICAL (DT=1200)","NUMERICAL (DT=1200)","ANALYTICAL (DT=600)","NUMERICAL (DT=600)"])

plt.subplot(2,1,2)
plt.plot(t1,er1)
plt.plot(t2,er2)
plt.xlabel("TIME (SEC)")
plt.ylabel("ABSOLUTE ERROR")
plt.legend(["DT=1200","DT=600"])
plt.tight_layout()
plt.show()

"""The numerical and analytical solutions for both cases are slightly different from each other. The absolute error for run 1 and run 2 is less than one in the beginning.
 For run 1 it increases with high rate and for run 2 it increases with low rate."""