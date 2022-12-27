import numpy as np
import matplotlib.pyplot as plt
import math as m

#domain
zmax = 500 #m
dz = -1 #m
phi = 30 #North Hemisphere

#forcing
M = 12 #m/s
theta = 80 #N

#model run
runtime = 5 #days
tmax = runtime*24*60*60 #sec
dt = 5 #sec
nt = int(tmax/dt)

#Constants
az = 5e-2 #m^2/s
rhos = 1020 #sea water density
rhoa = 1.2 #air density
cd = 1.3e-3
omega = 2*m.pi/(24*60*60) 

#coriolis force calculation
f = 2*omega*np.sin(np.deg2rad(phi))

#stability
deltat = dz**2/az
if deltat>dt:
    print("Stable dt")
else:
    print("Unstable dt")
#Domain
u = np.zeros(500)
v = np.zeros(500)

 #model
alpha = dt*f
beta = 0.25* alpha**2
#wind u and v
wnd_u = M*m.sin(90-theta)
wnd_v = M*m.cos(90-theta)
taux = rhoa*cd*wnd_u*M
tauy = rhoa*cd*wnd_v*M 
surf_u = []
surf_v = []
for i in range(nt):
    surf_u.append(u[0])
    surf_v.append(v[0])
    u[0] = u[1] + taux*dz/(az*rhos)
    v[0] = v[1] + tauy*dz/(az*rhos)
    for k in range(1,len(u)-1):
        dv = az*dt*((v[k-1]+v[k+1]-2*v[k])/dz**2)
        du = az*dt*((u[k-1]+u[k+1]-2*u[k])/dz**2)
        u[k] = ((1-beta)*u[k] + alpha*v[k] + 0.5*alpha*dv + du)/(1+beta)
        v[k] = ((1-beta)*v[k] - alpha*u[k] - 0.5*alpha*du + dv)/(1+beta)
curr_m = np.sqrt(u**2 + v**2)
surf_u = np.array(surf_u)
surf_v = np.array(surf_v)
txt1 = np.savetxt("surf_output.txt",np.c_[surf_u,surf_v])
txt = np.savetxt("output.txt",np.c_[u,v,curr_m],header= "u,v,m")