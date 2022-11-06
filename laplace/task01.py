import matplotlib.pyplot as plt
import numpy as np

kj1,kj2,kj3=np.loadtxt("task01_jacobi.txt",unpack=True)
kg1,kg2,kg3=np.loadtxt("task01_gauss.txt",unpack=True)
x=np.arange(1,11,1)

plt.subplot(1,2,1)
plt.plot(x,kj1)
plt.plot(x,kj2)
plt.plot(x,kj3)
plt.xlabel("values")
plt.ylabel("value position")
plt.legend(["k=10","k=20","k=50"])
plt.title("Jacobi method")

plt.subplot(1,2,2)
plt.plot(x,kg1)
plt.plot(x,kg2)
plt.plot(x,kg3)
plt.xlabel("values")
plt.ylabel("value position")
plt.legend(["k=10","k=20","k=50"])
plt.title("Gauss method")
plt.tight_layout()
plt.show()