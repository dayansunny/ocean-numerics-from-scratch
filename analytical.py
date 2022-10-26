import matplotlib.pyplot as plt

f=open('output.txt','r')
t=[]
c=[]
for i in range(15):
    txt=f.readline()
    lst=txt.split()
    t.append(float(lst[0]))
    c.append(float(lst[1]))

plt.plot(t,c)
plt.xlabel("TIME (SEC)")
plt.ylabel("C")
plt.title("Analytical Solution")
plt.show()

