= ENEL419 --- 2026/10/05

== Knowledge Check

Suppose that $X$ has a discrete uniform distribution on the integers $0$-$9$.

- The mean of $X$, $E[X]$ is
- The variance of $X$, $sigma_X^2$ is
- The mean of $Y=5X$, $E[Y]$ is
- The variance of $Y$, $sigma_Y^2$ is

$ p_X(x)_(x=0,1,dots 9)=1/10 $

$ E(X)=sum_(x=0)^9 x p_X (x)=(sum_(x=0)^9x)/10=4.5 $

$ sigma_X^2=E[(X-mu_X)^2]=sum_(x=0)^9 (x-4.5)^2p_X (x)=8.25 $

$ E[Y]=5E[X]=22.5 $

$ sigma_Y^2=5^2sigma_X^2=206.25 $

== Shortcut Formula for Variance

$ sigma_X^2=E[(X-mu_X)^2] = E[X^2]-2mu_X E[X]+mu_X^2 $

$ sigma_X^2=E[X^2]-mu_X^2 $

- $E[X^2]$ is the mean square value (or second moment of $X$).
- $sigma_X^2=E[(X-mu_X)^2]$ is the second central moment or variance.

== Properties of Variance
$ sigma_Y^2=E[Y^2]-mu_Y^2 $
1. $Y=b="const" => mu_Y=b$; $E[Y^2]=b^2=>sigma_Y^2=0$
2. $Y=a X=>mu_Y=a mu_X$;

$ E[Y^2]=sum_x a^2x^2p_X (x)=a^2E[X^2] $
$ sigma_Y^2=a^2E[X^2]-a^2mu_X^2=a^2(E[X^2]-mu_X^2) $
$ sigma_Y^2=a^2sigma_X^2 $