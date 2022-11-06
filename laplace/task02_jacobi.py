import matplotlib.pyplot as plt
import numpy as np

ny=5
nx=10
n=np.arange(1,nx+1,1)
n1=np.arange(1,ny+1,1)
j1=[]
j2=[]
j3=[]

f1=open("task02_jacobi10.txt","r")
f2=open("task02_jacobi20.txt","r")
f3=open("task02_jacobi50.txt","r")
for i in range(ny):
    txt1=f1.readline()
    lst1=txt1.split()
    j1.append(lst1)

    txt2 = f2.readline()
    lst2 = txt2.split()
    j2.append(lst2)

    txt3 = f3.readline()
    lst3 = txt3.split()
    j3.append(lst3)

plt.suptitle("Jacobi method")
plt.subplot(2,2,1)
plt.contourf(n,n1,j1)
plt.title("K=10")
plt.colorbar()

plt.subplot(2,2,2)
plt.contourf(n,n1,j2)
plt.title("K=20")
plt.colorbar()

plt.subplot(2,2,3)
plt.contourf(n,n1,j3)
plt.title("K=50")
plt.colorbar()
plt.show()