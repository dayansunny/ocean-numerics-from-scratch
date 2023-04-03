import numpy  as np # load libraries
import matplotlib.pyplot as plt
data = np.loadtxt('CSIRO_Recons_gmsl_yr_2011.txt') # read input files
x = data[:, 0] # define x and y data
y = data[:, 1]
plt.ylabel('Sea level (mm)')
plt.xlabel('Year')

#plt.gca().invert_yaxis() # invert y axis
plt.plot(x, y,label="Church and White, 2011") #plot figure

txt = np.loadtxt('fit.txt') # read input files
x2 = txt[:, 0] # define x and y data
y2 = txt[:, 1]
plt.ylabel('Sea level (mm)')
plt.xlabel('Year')
plt.plot(x2, y2,label="fitted") #plot figure

plt.show()
