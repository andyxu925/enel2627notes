= ENEL475 --- 2026/10/07

== Current and Current Density

=== Current

What is electrical current?

Electrical current is the total flow (flux) of charges per unit time through a conductor's cross-sectional area:

$ I = (dif Q)/(dif t) $

Note that:

- The cross-sectional area, flow direction, and magnitude may vary.
- We need to consider what happening point by point at surface $S$ through which we want to calculte current.
- The incremental current through a small piece of a surface is:$ dif I = arrow(J) dot dif arrow(S) $


From this, we obtain the total current through surface $S$ as:

$ I = integral.double_S arrow(J) dot dif arrow(S) $

where:

- $S$ can be any arbitrary shape.
- $I$ is the rate of change of *charge* per unit time.
- $arrow(J)$ is the rate of change of *charge density* per unit time.

=== Current Density

Consider a _slug_ of charges in a wire that is moving with the applied field:

$
  dif I =
  (dif Q)/(dif t) =
  rho_v (dif v)/(dif t) =
  rho_v (dif S dif x)/(dif t)
$

$
  arrow(J) dot dif arrow(S) =
  (J_x hat(a)_x +
  J_y hat(a)_y +
  J_z hat(a)_z) dot
  (dif S hat(a)_x)
$

$
  J_x dif S =
  rho_v (dif S dif x)/(dif t) =>
  J_x = rho_v (dif x)/(dif t) = rho_v v_x
$

==== Example --- Copper Wire

We may obtain time by:

$ t = L/v_d $

where:

- $t$ is the time.
- $L$ is the length.
- $v_d$ is the drift velocity.


Drift velocity is related to current density through the relationship:

$ arrow(J) = rho_v arrow(v)_d $

Substituting this into the relationship between time and drift velocity we obtain:

$ t = (L rho_v)/J $

In copper:

- The number density of electrons is: $ N_e = 8.45 times 10^(28) $
- The charge of an electron is: $ e = -1.609 times 10^(-19) $

The charge density $rho_v$ is related to the number density through the relationship:

$ rho_v = N_e e $

Substituting this into the relationship between time and charge density we obtain:

$ t = (L N_e e)/J $

The current density is expressed as:

$ J = I/A $

Substituting this into the relationship between time and current density we obtain the final expression for time as:

$ t = (L N_e e A)/I $

Hence, we obtain the value for time in seconds as:

$ t = 38226899.41 $

In minutes as:

$ t = 637114.9901 $

In hours as:

$ t = 10618.58317 $

In days as:

$ t = 442.4409654 $

Consider a closed circuit connected to a voltage source. When the source is activated, a transient electromagnetic field propagates through the space surrounding the conductor at a significant fraction of the speed of light.

Let the electric field be denoted as $arrow(E)$ and the resulting current density as $arrow(J)$. The moment the switch is closed, $arrow(E)$ is established almost instantaneously throughout the entire conductor. Consequently, every free electron within the wire experiences an electrostatic force simultaneously, rather than waiting in a queue.

For a practical device such as a lightbulb, the electrons *already residing within the filament* do not need to wait for charge carriers to travel from the power source. Instead, they are acted upon immediately by the local electric field. While the physical net displacement of any individual charge carrier (its drift velocity) remains extremely small, the delivery of electrical energy occurs rapidly via the electromagnetic wave established by the source.

== Continuity of Current

Consider a closed surface $S$ which surrounds some volume and is some arbitrary shape. Assume that charge can neither be created nor destroyed (technically, it can, in the form of converting other forms energy into charge).

Consider a current density $arrow(J)$ flowing in and out of the surface. the total current through that closed surface $S$ is given by:

$ I = integral.surf_S arrow(J) dot dif arrow(S) $

If the total current $I$ is *non-zero* then there must be a current source inside $S$ to maintain continuity of current. If we allow for the creation or absorption of current, the relationship becomes:

$ integral.surf_S arrow(J) dot dif arrow(S) + (dif Q)/(dif t) = 0 $

The current flowing out of this surface must be balanced by the creation of current inside this surface. This is *Kirchoff's Current Law*. This is the integral form of continuity of current; it is similar to the divergence operator. The point form of this relationship is given thus:

$ arrow(nabla) dot arrow(J) + (dif rho_v)/(dif t) = 0 $

Hence, we now have Kirchoff's Current Law in integral form and point form.

== Conductivity