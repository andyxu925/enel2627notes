= ENEL469 (IC Biasing) --- 2026/10/09

Integrated circuits (ICs) have millions or billions of transistors in them. How can we bias them in a single piece of a circuit?

== Two-Transistor Current Source (Current Mirror)

How can we ensure our circuit has a constant current supply? Observe that Q1 is the reference transistor; it basically sets the reference current in the circuit. Observe that the two bases are at the same voltage; hence, the current depends on the base-emitter voltage.

The two transistors are identical:

$ V_(B E 1) = V_(B E 2) = V_(B E "(on)") $

$ I_(B 1) = I_(B 2) = I_B $

$ I_(C 1) = I_(C 2) = I_o $

Strictly considering, $I_"ref" != I_(C 1)$. However, for large $beta$ values:

$ I_"ref" approx I_(C 1) = I_o $

This is a mirror circuit where the reference current is mirrored to the load. Notice that:

$ I_"ref" approx I_o = (V_(C C)-V_(B E "(on)"))/R_"ref" $

== Current Source in a Practical Circuit