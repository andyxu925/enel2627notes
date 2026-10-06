= ENEL475

== Solved Example --- Stored Energy in a Capacitor

Find the stored energy in a parallel plate capacitor with surface area $S$ and plate separation $d$ by:

1. Solving for the electric field and using energy expression (can assume infinite sheets of charge); and compare with
2. Solving using circuit relation $W=1/2C V^2$

We begin by finding the fields within the 2 parallel plates. We have discussed 3 methods: Coulomb's law, electric potential, and Gauss's law. We have already determined the electric field using Coulomb's law. It is reasonable to make the assumption that parallel plates extend infinitely.

For a single sheet of charge

$ arrow(E)=rho_S/(2epsilon_0) hat(a)_r $

Hence, for our configuration of two sheet of charge

$ |arrow(E)_1|=rho_S/(2epsilon_0)hat(a)_n $

$ |arrow(E)_2|=rho_S/(2epsilon_0)hat(a)_n $

Consider the physical interpretation of our configuration: above and below the two sheets, i.e., outside of the parallel plates, there is no electric field. Within the parallel plates, there is double the electric field of a single sheet.

The electric field within the parallel plates is thus expressed as

$ arrow(E)=-rho_s/epsilon_0hat(a)_z $

From the relationship between electric flux density and electric field intensity,

$ arrow(D)=epsilon_0E=-rho_s hat(a)_z $

The energy within the parallel plates is thus expressed as

$ W_e=1/2integral.triple_V (arrow(D)dot arrow(E))dif V $

$ W_e=1/2integral.triple_V (-rho_s hat(a)_z dot-rho_s/epsilon_0) dif V $

$ W_e=1/2integral.triple_V (rho_s^2/epsilon_0) dif V $

$ W_e=1/2rho_s^2/epsilon_0S d $

We now use an alternative expression for the energy.

$ W_e=1/2Q V=1/2integral.double_"sources" rho_s V $

$ W_e=1/2(rho_s S)(rho_s d)/(epsilon_0) $

$ W_e=1/2rho_s^2/epsilon_0S d $

We now use the expression

$ W_e=1/2C V^2=1/2Q V $

$ C = Q/V $

From Gauss's law, we note

$ Q = (display(integral.surf_S arrow(D)dot dif arrow(s)))/(display(-integral_L arrow(E) dot dif arrow(l))) $

If you increase the fields, does the capacitance change? No, because it is in both the numerator and the denominator. The method to increase the electric field is to increase the amount of charge; this increases the numerator in the same proportion as the denominator and hence they practically cancel out and the capacitance stays the same.

The only things that make the capacitance change are the structure/geometry (changing $S$ or $d$ changes the volume we integrate over or changes the potential) or we can change the capacitance by changing the permitivitty (higher permitivitty gives higher capacitance). This does not show up in our expressions because we have $1/epsilon_0$. If the permitivitty changes, the charge density actually changes as well.

If $C=Q/V$, then

$ C = (2W_e)/V^2 $

This is another way to find capacitance. *Capacitance is the ratio of the stored energy to the potential squared.*