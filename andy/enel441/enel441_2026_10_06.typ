= ENEL441 --- 2026/10/06

== Example --- State-Space

The torque applied by the motor is known. The angular position of the right disk is measured.

We will:

- Obtain governing differential equations.
- Derive and analyze a state-space representation.

For disk 1

$ sum T_1 = J_1 alpha_1 $

From this, we obtain

$ T_M - b_1 (dif theta_1)/(dif t) + k theta_2 - k theta_1 = J_1 (dif^2 theta_1)/(dif t^2)  $

For disk 2

$ sum T_2 = J_2 alpha_2 $

From this, we obtain

$ k theta_1 - b_2 (dif theta_2)/(dif t) - k theta_2 = J_2 (dif^2 theta_2)/(dif t^2) $

At this point, we could take the Laplace transform and obtain a fourth-order transfer function. Instead, we will try to obtain a state-space representation of this system.

Recall that our state-space equations are

$ (dif x)/(dif t) = A x + B u $

and

$ y = C x + D u $

We take our state vector as

$ x = mat(theta_1; dot(theta)_1; theta_2; dot(theta)_2) = mat(x_1; x_2; x_3; x_4) $

For disk 1

$ J_1 (dif x_2)/(dif t) = -k x_1 + k x_3 - b_1 x_2 + T_M $

For disk 2

$ J_2 (dif x_4)/(dif t) = k x_1 - b_2 x_4 - k x_3 $

From this, where $u = T_M$ and $y=theta_2$, for $(dif x)/(dif t) = A x + B u$, we obtain

$
mat(
(dif x_1)/(dif t);
(dif x_2)/(dif t);
(dif x_3)/(dif t);
(dif x_4)/(dif t)
)
=
mat(
0,1,0,0;
-k/J_1,-b_1/J_1,k/J_1,0;
0,0,0,1;
k/J_2,0,-k/J_2,-b_2/J_2;
)
mat(
x_1;
x_2;
x_3;
x_4;
)
+
mat(
0;
1/J_1;
0;
0;
)
u
$

Observe that $A$ and $B$ are *matrices of constants* and represent our system.

Then, for the equation $y = C x + D u$, we obtain

$
  y =
  mat(0,0,1,0)
  mat(
  x_1;
  x_2;
  x_3;
  x_4;
  )
  +
  mat(0)u
$

These four matrices fully represent the system.

In summary

$
  A=mat(
  0,1,0,0;
  -k/J_1,-b_1/J_1,k/J_1,0;
  0,0,0,1;
  k/J_2,0,-k/J_2,-b_2/J_2;
  )
$

$
  B=mat(
  0;
  1/J_1;
  0;
  0;
  )
$

$
  C=mat(0,0,1,0)
$

$
  D=0
$

== Eigenvalues of the $A$ Matrix

Assume $A$ is diagonal. Calculate the transfer function of the system. What do you notice about the poles of the system?

$
  A
  =
  mat(
  a_11;
  ,a_22;
  ,,a_33)
$

We use the formula

$ G(s)=C(s I - A)^(-1) B + D $

We will fix the $B$ matrix as

$
  B
  =
  mat(
  1;
  1;
  1;)
$

We will fix the $C$ matrix as

$
  C=mat(1,1,1)
$

We will fix the $D$ matrix as

$
  D=0
$

Note that these are arbitrary values. The main feature is that $A$ is diagonal.

We now substitute these matrices into our equation

$
  G(s)=C(s I - A)^(-1)B + D
$

$
  G(s)=
  mat(1,1,1)
  [mat(
  s;
  ,s;
  ,,s;)
  -
  mat(
  a_11;
  ,a_22;
  ,,a_33)]^(-1)
  mat(1;1;1)
$

$
  G(s)=
  mat(1,1,1)
  mat(
  s-a_11;
  ,s-a_22;
  ,,s-a_33)^(-1)
  mat(1;1;1)
$

When we invert this matrix, we obtain

$
  G(s)=
  mat(1,1,1)
  mat(
  1/(s-a_11);
  ,1/(s-a_22);
  ,,1/(s-a_33))
  mat(1;1;1)
$

Simplifying this, we obtain

$
  G(s)=
  mat(1,1,1)
  mat(
  1/(s-a_11);
  1/(s-a_22);
  1/(s-a_33))
$

$
  G(s)=
  1/(s-a_11)+
  1/(s-a_22)+
  1/(s-a_33)
$

Observe that the poles of our transfer function are the eigenvalues of our $A$ matrix that is diagonal.