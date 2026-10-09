= ENEL469 --- 2026/10/07

== Example

Consider an amplifer with an open-circuit voltage gain of:

$ A_(v o) = 200 $

and a load voltage gain of:

$ A_(v l) = 60 $

Now consider a second speaker in parallel; the load voltage gain of the amplifier will be reduced; the voltage gain will not be constant.

== Small-Signal Analysis of Two Common-Emitter Amplifiers

=== Voltage Gain

Consider two amplifiers; assume that they are designed properly.

Consider the first amplifier with a voltage gain of:

$ A_(v o 1) = x = 100 $

and the second amplifier with a voltage gain of:

$ A_(v o 2) = y = 100 $

When the second amplifier is connected to the first amplifier, the voltage gain of the first amplifier is reduced because the second amplifier acts as a load to the first amplifier.

== Small-Signal Analysis of a Common-Emitter Amplifier with Emitter Resistor

Consider a different amplifier with an emitter resistor. Note that the previous configuration did not have an emitter resistor; an amplifier with an emitter resistor is the most practical configuration.

For an amplifier without an emitter resistor, use the $pi$-model, otherwise, use the $T$-model. Note that both models will obtain the same result; however, choosing the appropriate model eases analysis and calculations.

=== Input Resistance

The input resistance at the base $R_(i b)$ is obtained as:

$ R_(i b) = v_b/i_b $

or:

$ R_(i b) = ((beta + 1)v_b)/i_e $

since $i_e = (beta + 1)i_b$.

Typically $r_o >> r_e$ and $r_o >> R_E$; hence, we may consider than $r_o$ is an open circuit. Setting $r_o = infinity$, we obtain:

$ R_(i b) = (beta + 1)(r_e + R_E) $

Note how the factor $(beta + 1)$ is introduced in the input resistance; it will be used frequently. Observe that the current through $r_e$ and $R_E$ is not $i_b$ but $i_e$. Hence, $R_(i b)$ contains the factor $(beta + 1)$.

=== Output Resistance

$
  R_o =
  R_C parallel
  [r_o +
  {R_E parallel
  (r_e +
  (R_1 parallel R_2) /
  (beta + 1))}]
$

From the circuit diagram, we observe that $R_C$ is in parallel with the rest of the circuit. The dependent current source $g_m v_(b e)$ is an open circuit. $R_E$ is connected to $R_1$ and $R_2$ in parallel. $r_e$ is in series with the two resistors $R_1$ and $R_2$ which are connected in parallel. $(beta + 1)$ appears in the denominator because $R_1$ and $R_2$ do not see $i_e$ but $i_b$; hence, the factor of $(beta + 1)$ appears within the denominator of the resistors at the base. Observe that the value obtained for $R_o$ from this equation is approximately $R_C$, i.e., $R_o approx R_C$.

Where would $R_s$, i.e., the internal source resistance, go in this equation if it was not ignored? It would be connected to $R_1$ and $R_2$ in parallel, and the term $R_s parallel R_1 parallel R_2$ appears in the numerator of the fraction within the equation.

If $r_o >> r_e$ and $r_o >> R_E$, then by setting $r_o = infinity$ we obtain:

$ R_o = R_C $

and:

$ R_(o L) = R_o parallel R_L $

=== Voltage Gain

The voltage gain $A_v$ is obtained as:

$ A_v = v_o/v_i = (-i_c(R_C parallel R_L))/(i_e(r_e + R_E)) $

or:

$ A_v = (-alpha(R_C parallel R_L))/((r_e + R_E)) $

or:

$ A_v = -alpha/r_e times (R_C parallel R_L)/((1 + 1/r_e times R_E)) $

Using $g_m = alpha/r_e approx 1/r_e$, we obtain:

$ A_v approx -(g_m (R_C parallel R_L))/((1 + g_m R_E)) $

Observe that the voltage gain is reduced with an emitter resistor; then why do we use an emitter resistor? *For thermal stability.*

=== No-Load Voltage Gain

The no-load voltage gain $A_(v o)$ is:

$ A_(v o) approx -(g_m R_C)/((1 + g_m R_E)) $

For an open circuit:

$ A_(v o) approx -(R_C)/(r_e + R_E) $

or:

$ A_(v o) = "total resistance in the collector"/"total resistance in the emitter" $

=== Current Gain

The current gain remains the same:

$ A_i = beta $

=== Bypass Capacitor

We have observed that the voltage gain of the common-emitter amplifier with an emitter resistor drops by a factor $(1 + g_m R_E)$. Why do we use the emitter resistor, $R_E$?

- If $I_C$ increases because of temperature,
- Then $V_(R E)$ will increase,
- This increase in $V_(R E)$ will decrease $V_(B E)$,
- This decrease in $V_(B E)$ will decrease $I_B$,
- This decrease in $I_B$ will decrease $I_C$,
- This is called *negative feedback*.

How can we take the advantage of this thermal stability without losing voltage gain?

Let the signal bypass $R_E$ but make the DC biasing current flow through $R_E$ by using a capacitor. This capacitor is called an *emitter bypass capacitor.*

Now:

$ A_v = -g_m (R_C parallel R_L) $

== Small-Signal Analysis of a Common-Collector Amplifier

We use the $T$-model because there is an emitter resistor $R_E$.

Observe that $r_o$ is in parallel with $R_L$. The resistances are found with the same methodology as the other amplifier configurations.

=== Input Resistance

*ADD FORMULAS*

=== Output Resistance

*ADD FORMULAS*

Notice that the resistors on the base side are *divided by $(beta + 1)$*. Observe that the output resistance equation is different from other amplifier configurations, as well as the inclusion of $R_s$. If $R_s$ is not given, it is reasonable to ignore it.

=== Voltage Gain

*ADD FORMULAS*

voltage divison of $v_i$ from base to emitter across $r_e$ and $R_E parallel r_o parallel R_E$ this is $v_o$ *EXPAND*

$A_v$ cannot be higher than one, if $R_L$ vs $r_e$ is similar, $A_v$ can be significantly lower than one. this is due to the voltage division. it is reasonable to say common-collector voltage gain is 1, i.e., no voltage gain, i.e., unity gain.

note that there is current gain, it is still $beta$. *NO VOLTAGE GAIN*

hence power gain for cc is just $beta$.

ce has v and i gain, so power gain is really higher

ce first choice for high power gain

cb has current gain less than 1, $alpha$ ic/ie, emitter is in, base common, out collector, gives $alpha$

recall beta common emitter cur gain
alpha common base cur gain

again cb has voltage gain, no negative/phase, current gain is le 1, *only CE has high power gain because it has vi gain*, cc is i gain no v, cb is v gain no i

observe cc has no negative sign, recall from logic circuits, cc has no phase, only ce has phase