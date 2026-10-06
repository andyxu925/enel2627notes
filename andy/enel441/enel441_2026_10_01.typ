#import "@preview/unify:0.8.1"

= ENEL441

== Modelling and Representations of Systems

Which Bode plot corresponds to the following transfer function:

$ (s+1)/((s+1)(s+100)) $

#figure(
    image("1.png")
)

The top-left Bode plot corresponds to the given transfer function.

There are 3 frequencies of interest: $1$, $10$, $100$.

From the Bode plot approximation for zeros and poles, at $s=1$ the Bode plot bends/slopes upwards with a slope of 20 dB / decade. At $s=10$ the Bode plot flattens out as the pole counteracts the previous zero. At $s=100$ the Bode plot begins to slope downwards at a slope of -20 dB/decade. Hence, the top-left Bode plot corresponds to the given transfer function.

== State Space

$ (d x)/(d t) = A x+B u $
$ y = C x + D u $

$ A = mat(-1/(R_1C), 1/C;-1/L, -R_2/L) $
$ B = mat(0;1/L) $
$ C = mat(0,1) $
$ D = 0 $

$ x=mat(v_c;i_c) $

$ u = V_("in") $

$ y = i_u $


Variables exist in the circuit (measurable), think of as latent variables.

Observe that instead of writing a transfer function or differential equation, we have 4 matrices that are not functions of any variables, just constant matrices.

To derive the 4 matrices for a circuit for example, know input and output, and states would be given. From here, the matrices should be able to be found.

== How is a state-space representation related to a transfer function?

Recall:

$ cal(L)[(d x)/(d t)]=s X(s) $

where there are no initial conditions.

$ cal(L)[mat( (d x_1)/(d t); (d x_2)/(d t) )] = mat(  s X_1(s) ; s X_2(s)) $ 

Take the Laplace transform of the state update equation:

$ s X(s)=A X(s)+B U(s) $
$ X(s)=(s I-A)^(-1) B U(s) $

Take the Laplace transform of the output equation:

$ Y(s)=C X(s)+D U(s) $
$ Y(s)=C(s I - A)^(-1) B U(s) + D U(s) $

Therefore, the transfer function is

$ P(s)=C(s I - A)^(-1) B + D $

Note that one system has only one transfer function, therefore this *must* be the transfer function of the system.

Note that it is possible to calculate the transfer function from these matrices.

== What if we used mesh analysis?

This means we used different states.

Choose states $i_1$ and $i_2$, where $i_1$ is the current in the bottom loop, $i_2$ is the current in the top loop.

For our state vector:

$  mat(i_1(t);i_2(t))   $

These are different states than before.

For the bottom loop:

$  -v_("in")+v_R_1+v_R_2+v_L   = 0       $

Recall that:

$ i_C=C (d v)/(d t)  $
$ v_L=L (d i)/(d t) $

Then, from the bottom loop equation:

$ -v_("in")+(i_1-i_2)R_1+i_1 R_2 + L (d i_1)/(d t)=0 $

This is in terms of all the other state variables. Hence, we can write

$ (d i_1)/(d t)=v_("in")/L-(i_1-i_2)R_1/L-i_1 R_2/L $
$ (d i_1)/(d t)=1/L v_("in") - (R_1+R_2)/L i_1 + R_1/L i_2 $

We consider the top loop now:

$ v_c - v_R_1 = 0 $

$ 1/C integral_0^tau i_C dif tau - (i_1-i_2)R_1 = 0 $
$ 1/C i_C - ((d i_1)/(d t) - (d i_2) / (d t))R_1 = 0 $
$ (d i_2)/(d t) = $
iongaf bruh


For our state-space equation:

$ (d x)/(d t)=A x+B u $

$ mat(i_1 ';i_2 ')
=mat((-R_1 -R_2)/L, R_1/L;
(R_1+R_2)/L, R_1/L-1/(R_1 C)
)
mat(i_1; i_2)
+mat(1/L;1/L)v_("in") $


$
y(t)=C x+D u
$
$
y(t)=
mat(1,0)
mat(i_1; i_2)
+mat(0)v_("in") $

These $A B C D$ matrices are different from the one before. We picked a different state and were still able to analyze but with different matrices; this is completely unlike transfer functions, state-space representations are *not unique*, transfer functions *must be unique*.