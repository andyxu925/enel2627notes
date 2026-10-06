= ENEL469 --- 2026/10/05

== Transistor as an Amplifier

When you have a set biasing, that means there is a set operating point.

A transistor is a voltage-controlled current source. Recall that in our small-signal model we had a voltage-controlled current source with value $g_m v_"be"$.

With changes in the base voltage, there are changes in the base current.

#figure(
    image("3.png")
)

Observe that the base current swings between 20 and 10 microamperes. Because we can directly relate the collector current to the base current, if the base current swings some value $A$, then the collector current also swings some value $beta A$. Observe that $i_C$ swings between 4 mA and 2 mA, as well as the swing of the transistor's $Q$-point.

Note the interconnection/correlation of the two graphs.

When there is no signal applied, the collector-emitter voltage $v_"ce"=4$, when $Q$-point swings to 4 mA, $v_"ce"=2$ and when it swings to 2 mA, $v_"ce"=6$.

From the graph we can obtain (from the ratio of change in $i_C$ over the change in $i_B$)

$ A_i=200=beta $

Note that $beta$ is the current gain of the transistor.

For the voltage gain we can obtain (from the ratio of change in $v_"ce"$ over the change in $v_"be"$)

$ A_v = -222 $

Note that increase in input voltage results in a decrease in output voltage.

The power gain is thus calculated as

$ A_p = 44400 $

The negative voltage gain indicates a 180 degree phase difference between input and output voltages.

With a common-collector configuration there is no phase difference, with a common-emitter configuration there is a 180 degree phase difference. Recall that in the design of logic gates there were 2 options, add a resistor to the collector or a add a resistor to the emitter.

== Coupling Capacitors

Always consider capacitors as shorted for the signal.

== Example

#figure(
  image("4.png")
)

We need the biasing parameters to determine the small-signal parameters. Apply the small-signal formulas following.

Next we find the signal voltage at the base, i.e., $v_pi$. This is done by a voltage division calculation between $R_s$ and $R_"in"$. Notice that only 80.3% of the input signal appears at the base. This is *only because of $R_s$.* This is a problem inherent to real-world circuits.

The open-circuit voltage gain is determined by applying the previously discussed formula. Observe that when applying $R_L$, the voltage gain drops massively.