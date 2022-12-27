import numpy as np

# Domain
zmax = 500
dz = 5
phi = 45
nz = int(zmax/dz)

# Constants
rhow = 1025
rhoa = 1.125
cd = 0.0013
az = 0.7
om = 7.29E-5
f = 2*om*np.sin(phi*np.pi/180)

# Run
dt = 10
tmax = 5*60*60
nt = int(tmax/dt)
alp = dt*f
bet = 0.25*alp*alp

# Initial Conditions
u = np.zeros(nz+1)
v = np.zeros(nz+1)
un = np.copy(u)
vn = np.copy(v)
u_i = np.copy(u)
v_i = np.copy(v)

# Forcings
ws = 10
wd = 0
u0 = ws*np.sin(wd)
v0 = ws*np.cos(wd)
taux = rhoa*cd*ws*u0
tauy = rhoa*cd*ws*v0

# Stability
if (dt<(1/abs(f))) and (dt<((0.5*dz*dz)/az)):
    print("The model is stable for this time step")
else:
    print("The model is unstable for this timestep. Reduce Timestep")

# Model Run
usur = []
vsur = []
for n in range(nt):
    u[0] = u[1] + ((taux / (az * rhow)) * dz)    # Surface BC
    v[0] = v[1] + ((tauy / (az * rhow)) * dz)    # Surface BC
    a = u[0]
    b = v[0]
    for k in range(1,nz):
        du = az * ((u[k + 1] + u[k - 1] - (2 * u[k])) / (dz ** 2))
        dv = az * ((v[k + 1] + v[k - 1] - (2 * v[k])) / (dz ** 2))
        un[k] = (((1 - bet) * u[k]) + (alp * v[k]) + (0.5 * alp * dv) + du) / (1 + bet)
        vn[k] = (((1 - bet) * v[k]) - (alp * v[k]) - (0.5 * alp * du) + dv) / (1 + bet)
    un[0] = a
    vn[0] = b
    usur.append(a)
    vsur.append(b)
    un[nz] = 0    # Bottom BC
    vn[nz] = 0    # Bottom BC
    u = np.copy(un)
    v = np.copy(vn)

fu = open("outu.txt",'w')
fv = open("outv.txt",'w')
f0 = open("outsur.txt","w")

for i in range(len(un)):
    fu.write("\n %10.7f \t %10.7f" %(u_i[i],un[i]))
    fv.write("\n %10.7f \t %10.7f" % (v_i[i], vn[i]))

for j in range(len(usur)):
    f0.write("\n %10.7f \t %10.7f" % (usur[j], vsur[j]))