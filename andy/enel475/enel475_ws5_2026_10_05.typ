= ENEL475 --- Worksheet 5

== Electrostatic Energy in a Coaxial Cable

Consider a straight, air-filled coaxial cable of length $L$, inner radius $a$, and outer radius $b$. Assume there is a charge density of $rho_s$ on the surface of the inner conductor and a charge density of $(-a rho_s) / b$ on the outer conductor. Some work must have gone into separating those charges, which means there is some potential energy stored up in this coaxial cable. In a typical question, you might be given only the charge configuration and the geometry (as above), and you are asked to find the stored energy. We could calculate this in one of several ways:

=== Question 1

Total energy stored using the fields $arrow(E)$ and flux densities $arrow(D)$ and

$ W_e=1/2integral.triple_v (arrow(D)dot arrow(E)) dif v $

=== Solution 1

$ W_e=1/2integral.triple_v (arrow(D)dot arrow(E)) dif v $

$ arrow(D) = (rho_s 2 pi a L)/(2 pi rho L) = (a rho_s)/rho $

$ W_e=1/2integral.triple_v ((a rho_s)/rho)^2/epsilon_0 dif v = 1/2integral.triple_v (a^2rho_s^2)/(rho^2epsilon_0) dif v $

$ W_e=(a^2rho_s^2)/(2epsilon_0)integral_0^L integral_0^(2pi) integral_a^b  1/rho^2 rho dif rho dif phi.alt dif z $

$ W_e=(a^2rho_s^2)/(2epsilon_0)integral_0^L dif z integral_0^(2pi) dif phi.alt integral_a^b  1/rho dif rho $

$ W_e=(a^2rho_s^2)/(epsilon_0)L pi ln((|b|)/(|a|)) $

=== Question 2

Total energy stored using potential $V$ and the charge density $rho_s$ and

$ W_e=1/2integral.double_S rho_s V dif S $

=== Solution 2

$ W_e=1/2integral.double_S rho_s V dif S $

$ W_e=1/2integral.double_S (a rho_s)/rho V dif S $