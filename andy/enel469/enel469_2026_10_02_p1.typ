= ENEL469 2026/10/02

== Small-Signal Parameters: Summary

Transconductance:

$ g_m=I_C/V_T $

Input resistance at the base:

$ r_pi=V_T/I_B $

Input resistance at emitter:

$ r_e=V_T/I_E $

Output resistance:

$ r_o=V_A/I_C $

== Small-Signal Model: $pi$-Model

Note that the small-signal model only applies for *AC signals*. It does not help with calculating DC biasing or voltages. It only helps when applying a signal at the input (e.g., base), then the applied signal sees the equivalent small-signal model circuit.

Recall that to convert an npn transistor circuit to a pnp transistor circuit we flip the current directions and voltage polarities.

Ideally the output resistance $r_o$ is infinite. If $r_o$ is finite then there is a leakage current. This is a waste of current and is undesirable. Connecting this to the characteristic curve, it should be as horizontal as possible. A higher $V_A$ is better because there is less output resistance and therefore less leakage current (?).

== Small-Signal Model: T-Model

Note that in the $pi$-model we did not use $r_e$. The T-model utilizes this parameter because we see it from the emitter side.

Observe that there is a current source, $r_e$ (emitter resistor), $r_o$ between collector and emitter, as well as that we are not using $r_pi$ here.

Note these $r$ parameters are not external resistors that are physically measurable, they are parameters within the transistor. They are biasing dependent, with fixed biasing all of these parameters are fixed.

Consider a voltage divider biased npn circuit and a signal applied at the base. *The external resistors within the circuit cannot be omitted from the small-signal model; the previous discussed circuits are for the transistor itself only.*

Refer to the circuit diagram. We have a DC voltage and an AC signal. If we want to see only the signal, by superposition we can deactivate the other sources. Hence, we deactivate the DC voltage source (short) to see the effect of the AC signal only. From this, we observe that the previous $V_CC$ connection goes to ground now. This is reflected in the small-signal $pi$-model of a common emitter amplifier. Note that for an AC signal $R_1$ and $R_2$ are seen as in parallel, but they are not for DC biasing (Thevenin's theorem).

Even for other variations of biasing, the external resistors must be included within the small-signal model. Note that the $pi$-model and T-model are equivalent and will give the same small-signal circuit.

== Input and Output Resistance of a CE Amplifier Using $pi$-Model

Note that dotted lines in circuit diagrams mean (when extended vertically) everything to the right side of the line is included within $R_("in")$ for example.

#figure(
    image("1.png")
)

From this circuit, the input resistance the base, $R_("in")$, is

$ R_("in")=v_("be")/i_b=(i_b r_pi)/i_b $

or

$ R_("in")=r_pi $

Now,

$ R_("in, s")=R_1||R_2||R_("in") $

Output resistance, $R_o$, is given by

$ R_o=R_C||r_o $

Recall that previously we have said to not deactivate dependent current sources, but here we have. In previous courses we did not know internal resistances, here the internal resistances are separated the current source is ideal with infinite internal resistance.

The current source $g_m v_("be")$ is considered open for determining resistance because it has become an ideal source after separating the internal resistance $r_o$.

== Input and Output Resistance of a CE Amplifier Using T-Model

Input resistance at the base, $R_("in")$, is

$ R_("in")=v_("be")/i_b=(i_e r_e)/i_b=(i_b(beta+1)r_e)/i_b $

$ R_("in")=(beta+1)r_e=r_pi $

*Notice that $R_("in")=r_e$, but it is multiplied by a factor $(beta+1)$.*

#figure(
    image("2.png")
)

Now,

$ R_("in, s")=R_1||R_2||R_("in") $

Output resistance, $R_o$, is given by

$ R_o=R_C||r_o $

The current source $g_m v_("be")$ is considered open for determining resistance because it has become an ideal source after separating the internal resistance $r_o$.