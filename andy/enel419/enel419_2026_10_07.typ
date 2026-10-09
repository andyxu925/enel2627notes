= ENEL419 --- 2026/10/07

== Knowledge Check

A random input $X$ has $E[X]=2$ and $E[X^2]=9$. A device produces the output $Y=3X$. What is $sigma_Y^2$.

- 15
- *45*
- 69
- 81

$ sigma_Y^2 = E[Y^2] - (E[Y])^2 $

The variance of $X$, $sigma_X^2$ is expressed as

$ sigma_X^2 = 9 - 2^2 = 5 $

Hence, the variance of $Y$, $sigma_Y^2$ is expressed as

$ sigma_Y^2 = 3^2 sigma_X^2 = 9 times 5 = 45 $

== Knowledge Check

A device transmits a packet repeatedly until the first successf transm. Each att succeeds indep with prob $p = 0.2$. Let $X$ cou th tot num of att unt th first succ att. Which stat is corr?

- $X$ is binomial with $E[X]=5$.
- $X$ is geometric with $E[X]=0.2$.
- *$X$ is geometric with $E[X]=5$.*
- $X$ is Poisson with $E[X]=0.2$.

Observe that $X$ is geometric.


== Knowledge Check

A rand var $X$ is unif dist over ${1,2,3,4}$. Usin def of mode and med for rand var, which statistic is corr?

- 2.5 is the unique mode and the unique median.
- There is no mode, and only 2 and 3 are medians.
- Every val in ${1,2,3,4}$ is a mode, and 2.5 is the only median.
- *Ev val in ${1,2,3,4}$ is a mode, and ev real num in $[2,3]$ is a med.*

The mode is the number with the highest probability; $X$ is uniform hence every number is a mode. The median is the number where at least half of the numbers are below it and half of the numbers are above it. Hence, every real number in $[2,3]$ is a median.

== Continuous Random Variable

=== Definition

A rand var $X$ is continuous if all its set of possible vals belongs to an entire interval of num. Example, $a <= X <= b$, where $a$ can tend to $-infinity$ and $b$ can tend to $infinity$.

=== Probability Distributions

A contin rand var $X$ is charact by two prob dist func:

1. Prob dens func (PDF), denoted $f_X (x)$.
2. Cumulative dist func (CDF), denoted $F_X (x)$

The CDF and PDF have the following relationship:

$ F_X (x) = P[X <= x] = integral_(-infinity)^x f_X (u) dif u => f_X (x) = (dif F_X (x))/(dif x) $

Why do we use the term probability density function instead of probability mass function? The probability density function describes how densely packed over an interval the probability is.

== Probability Density function

A func $f_X (x)$ is a prob dens func (PDF) of a cont rand var $X$, if it satisfies the foll 3 properties:

1. $ f_X (x) >= 0 $
2. $ integral_(-infinity)^infinity f_X (x) dif x = 1 $
3. $ P[a <= X <= b] = P[ a < X <= B] = P[ a <= X < B] = P[ a < X < B] $

$ P[a <= X <= b] = integral_a^b f_X (x) dif x $

=== Probability of a Continuous Random Variable

The prob $P[a <= x <= b]$ is the area of the region $a <= X <= b$.

For a cont rand var $X$

$ P[X = "constant"] = 0 $

This follows from the expression

$ integral_c^c f_X (x) dif x = 0 $

Observe that the PDF can exceed $1$. Consider a random variable from $0$ to $1/2$, where the PDF is equal to $2$. If we integrate from $0$ to $1/2$ the total probability is $1$, whereas the PDF is equal to $2$. The PDF does not represent the probability; the PMF directly represents a probability.

=== Example 1

Suppose the err in react temp, in degrees Celsius, for a controlled lab experim is a cont rand var $X$ having the PDF

$ f_X (x) = cases(x^2/3, 0) $

Verify that this is a valid PDF and eval the prob $P[0 < X <= 1]$.

Substituting the endpoints, we see that $f_X (x) >= 0$.

$ integral_(-1)^2 x^2/3 dif x = x^3/9|_(-1)^2 = 1 $

$ P[0 < X <= 1] = integral_0^1 x^2/3 dif x = x^3/9|_0^1 = 1/9 $

Hence, we can say that this is a valid PDF.


== Cumulative Distribution function

Properties of CDF:

- non-decreasing func from left toright.
- continuous
- $infinity$ = 1
- $-infinity$ = 0
- $F_X (b) - F_X (a)$
- $P[X > x] = 1 - P[X <= x] = 1 - F_X (x)$

=== Example 2
A rand var has PDF

$ f_X (x) = cases(x^2/3, 0) $

Find the CDF, $F_X (x)$ and use it to evaluate $P[0 < X <= 1]$.

Observe that there are 3 segments to this PDF. From $(-infinity,-1]$, the probability is $0$. From $(2,infinity)$, the probability is $1$.

From $[-1,2]$

$ integral_(-1)^x f(y) dif y = (x^3 + 1)/9 $

=== Example 3

A gov dept puts projects out on bid and gene has an estim of what a reason bid should be. Denote this est as $b$ where $(b > 0)$. The dept has det that the PDF of the win bid is giv by

$ f_X(x) = cases(5/(8b),0) $

Find the CDF and use it to det the prob that the winn bid is less than the dept's prelim est. That is; find $F_X (x)$ and $P[x < b]$, i.e., $F_X (b)$.

*AMEND TO SLIDES*

$2/5b$: $F_X (x)=0$

$ P[X<=b]=F(b)=0.375 $

In summary, break the PDF into segments and integrate segment by segment.

== CDF and PDF of Lin Transform of Rand Variable (AMEND)

Consider $Y = a X + b$

=== Example 4

iongaffffffffffffffffff

A rand var $X$ has PDF (REFER TO PREV CHANGE LATER IONGAF)

Find CDF of X

Find CDF of Y=2X-1
$ X = (Y-b)/a $

$ F_Y (y) = F_X ((y-b)/a) $

$ F_Y (y) = F_X ((y+1)/2) $

Find PDF of Y=2X-1

Observe that this is for the case of a linear transformation.