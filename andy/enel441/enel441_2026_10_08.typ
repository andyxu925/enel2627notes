#import "../lib.typ": *

= ENEL441 (Introduction to Feedback and Control) --- 2026/10/08

== Closed Loop

A closed loop contains the following components:

- A controller $K$.
- A reference signal (desired output) $r$.
- A measured output $y_m$.
- A difference between desired output and measured output $epsilon_m$.


== Why feedback?

- Performance:
  - Increase ability to follow desired signals.
  - Increase speed of system (better able to track fast signals).
  - Increase precision of system (high accuracy position control).
  - Stability.
  - Efficiency.
- Disturbance rejection:
  - Reduction of the effects of process noise/load disturbances.
- Robustness:
  - Reduction of the effects of model uncertainties.
  - Reduction of the effects of changing physics of the physical system.

== Simple Model of a Car

The free body diagram of a simple model of a car car has the force components:

- A force due to drag, $F_d = k_d v$, where $k_d$ is the drag coefficient and $v$ is the speed of the car.
- A force due to gravity, $F_g = m $, where $m$ is the mass of the car and $g$ is the acceleration due to gravity.
- A force due to friction $F_f = k_f v F_n$, where $F_n$ is the normal force and $k_f$ is the friction coefficient.

*What is the transfer function of the car?*

$ sum F = m a $

$ F_a - F_d - F_f = m a $

$ F_a - k_d v - k_f v F_n = m (dif v)/(dif t) $

$ F_a - k_d v - k_f v m g = m (dif v)/(dif t) $

$ F_a = m (dif v)/(dif t) + (k_d - k_f m g)v $

$ F_a (s) = m s V(s) + (k_d - k_f m g) V(s) $

$ V(s)/(F_a (s)) = 1/(m s + k_d + k_f m g) $

$ V(s)/(F_a (s)) = 1/(m s + k) $

where $k = k_d + k_f m g$.

== How are we able to speed up the response?

We can think about this in at least two ways:

1. From he point of view of the input to the car:
  - The controller is actively manipulating the input.
  - To reach your desired speed faster, initially you might press harder on the gas and let off as you get closer to your desired speed.
2. From the point of view of the poles of the system.
  - In open loop the transfer function from input to output is just the dynamics of the car.
  - In closed loop the transfer function from input to output has been changed, we have inserted a feedback loop and a controller.
  - The closed-loop transfer function will have different poles than the open-loop transfer function. The poles of the closed-loop system must be such that the step-response rise-time is less.

Note that the controller can only modify the inputs to the system; the controller cannot change the dynamics of the system.

== Input to the Car

Observe that the controller applies a large input to the input of the plant initially; as it approaches the reference signal the input gets smaller and smaller.

== Poles of Open-Loop and Closed-Loop Systems

In a closed-loop system, what is the transfer function from desired speed (reference signal) to output?

=== Closed-Loop Transfer Function

Find an expression for the transfer function $y(t)$ to $r(t)$ (assume $n$ and $d$ are zero).


$ Y(s) = P(s)U(s) $
$ Y(s) = P(s)K(s)epsilon(s) $
$ Y(s) = P(s)K(s)(R(s) - Y(s)) $

Gather all the terms with factors of $Y(s)$ to the left:

$ (1 + P(s)K(s))Y(s) = P(s)K(s)R(s) $

and solve for $Y(s)$:

$ Y(s) = (P(s)K(s))/(1+P(s)K(s))R(s) $

Observe that the input for a closed-loop system is a reference signal $r(s)$; the input for an open-loop system is an input $u(t)$.

== Comparing Open-Loop and Closed-Loop Rise Times

Note that for a first-order system the relationship between the settling time $T_s$ and $alpha$ does not apply.

The relationship between the rise time $T_r$ and $alpha$ is:

$ T_r = 2.2/alpha $

*What is the rise time of the open-loop system?*

$ P(s) = 1/(500s + 1000) $

$ P(s) = 1/(500(s + 2)) $

Hence,

$ alpha = 2 $

The rise time for this open-loop system is thus

$ T_r = 2.2/2 = qty(1.1,"s") $

*What is the rise time of the closed-loop system?*

$ P(s) = 1/(500s + 1000) $

$ K(s) = (500s + 1000)/s $

$ Y = (P K)/(1 + P K) $

$ Y = 1/s/(1 + 1/s) $

$ Y = 1/(s + 1) $

Hence,

$ alpha = 1 $

The rise-time for this closed-loop system is thus

$ T_r = 2.2/1 = qty(2.2,"s") $

Observe that the controller actually increased the rise-time, i.e., the controller slowed the system response.

== Effect of Disturbance on Output

*What is the transfer function from disturbance to output?*

$ Y = P U $

$ Y = P(D + K epsilon) $

$ Y = P(D - K Y) $

$ Y = P D + P K(R - Y) $

$ Y(1 + P K) = P D + P K R $

$ Y = P/(1 + P K)D + (P K)/(1 + P K)R $

=== Example

The disturbance was a sinusoid of $qty(0.01,"Hz")$. Based on the Bode Plot of $P/(1+P K)$ will the disturbance have a large impact on the output?

No. This demonstrates disturbance rejection in the design of controllers.