#import "/templates/lib.typ": conf, EE
#set document(title: "Convergence and Limit Theorems", author: "Abel Zhan")
#show: conf
#let V = math.op("Var")

= Modes of Convergence

A fraction of successes approaches a constant, yet its rescaled error
approaches a bell curve. These statements answer different questions:
where does the estimator settle, and what fluctuations remain? We assume
basic probability, expectation and variance. All variables are real; for
comparisons involving differences they live on the same probability space.
See @wasserman2004, Chapters 4 and 5, and @vaart1998, Chapters 2 and 3.

== Almost Sure Convergence

We say $X_n$ converges to $X$ almost surely if
$P({omega: X_n(omega) -> X(omega)})=1$. Follow a single outcome through
the sequence; except on a null set the path converges.

== Convergence in Probability

Write $X_n arrow.r^p X$ if $P(abs(X_n-X)>epsilon) -> 0$ for every
$epsilon>0$. At each index we measure how likely a large error is. The
exceptional outcomes may change with $n$.

== Convergence in $L^p$

For $p>=1$ and variables in $L^p$, convergence in $L^p$ means
$EE abs(X_n-X)^p -> 0$. Large errors are weighted by their magnitude, not
merely counted. For $p=2$ this is mean-square convergence.

== Convergence in Distribution

Write $X_n arrow.r^d X$ if $P(X_n<=t) -> P(X<=t)$ at each continuity
point of the limiting distribution function. Only laws matter: a joint
construction of the variables is not required.

== Relationships Between Modes of Convergence

Almost sure convergence implies convergence in probability by dominated
convergence applied to the indicators of errors exceeding $epsilon$.
Convergence in $L^p$ also implies convergence in probability by Markov's
inequality below. For the last implication, put $q_n=P(abs(X_n-X)>epsilon)$.

$ P(X<=t-epsilon)-q_n <= P(X_n<=t) <= P(X<=t+epsilon)+q_n. $

Let $n$ grow and then $epsilon$ decrease to zero. At continuity points the
outer limits agree. Thus convergence in probability implies convergence in
distribution. For a constant limit $c$ the converse holds too: evaluate the
limiting distribution function at $c-epsilon$ and $c+epsilon$.

== Counterexamples

*Same law, different outcomes.* Let $X$ be equally likely to be $-1$ or $1$.
Take $X_n=-X$. All laws are identical, yet $abs(X_n-X)=2$ always.

*Rare large errors.* For $U$ uniform on $(0,1)$, take $X_n=n$ if $U<1/n$
and zero otherwise. Each path eventually vanishes, but $EE abs(X_n)=1$.
Even almost sure convergence does not guarantee convergence in mean.

*Moving errors.* Partition $[0,1)$ into $2^k$ equal half-open intervals at
level $k$. List their indicators from left to right, then advance to the
next level, evaluating each at the same uniform draw. The probability of a
one is $2^(-k)$ and tends to zero, but every path has one hit at every level
and infinitely many misses. There is no almost sure limit.

= Probability Inequalities

== Markov's Inequality

For $Y>=0$ and $a>0$, the contribution of the event $Y>=a$ to $EE Y$ is
at least $a P(Y>=a)$. Dividing by $a$ gives

$ P(Y>=a)<= (EE Y)/a. $

For $L^p$ convergence, use $Y=abs(X_n-X)^p$ and $a=epsilon^p$. The
numerator tends to zero for every fixed tolerance $epsilon>0$.

== Chebyshev's Inequality

Apply Markov's inequality to $Y=(X-EE X)^2$ with $a=epsilon^2$. For finite
variance this bounds deviations on either side of the mean:

$ P(abs(X-EE X)>=epsilon)<= frac(V(X),epsilon^2). $

= Laws of Large Numbers

== Weak Law of Large Numbers

Let $X_1,X_2,dots$ be independent and identically distributed (i.i.d.) with
mean $mu$ and finite variance $sigma^2$. Independence removes all covariance
terms in the variance of $overline(X)_n=sum_(i=1)^n X_i/n$. Consequently

$ P(abs(overline(X)_n-mu)>=epsilon)<=sigma^2/(n epsilon^2) -> 0. $

This proves the finite-variance weak law. At success probability $p=0.5$,
$n=100$ and tolerance $0.1$, the bound is $0.25$. It is an upper bound,
not a normal approximation.

== Strong Law of Large Numbers

The i.i.d. strong law states that $overline(X)_n -> mu$ almost surely under
the weaker moment assumption $EE abs(X_1)<infinity$ @vaart1998, Chapter 2.
We use this theorem without proof. The preceding pointwise probability
bound does not establish it: the sum of the $1/n$ bounds diverges.

= Central Limit Theorem

#block(sticky: true)[For i.i.d. observations with $0<sigma^2<infinity$, the Lindeberg–Lévy CLT
@wasserman2004, Chapter 5, states]

$ frac(sqrt(n)(overline(X)_n-mu),sigma) arrow.r^d cal(N)(0,1). $

The law of large numbers concerns the unscaled mean. The CLT magnifies its
error by $sqrt(n)$ because the standard deviation of the mean is
$sigma/sqrt(n)$. It does not assert normality of the original observations
or give a finite-sample error guarantee. For normal observations the displayed
standardized variable is already standard normal for each $n$.

= Transformations and Operations on Limits

== Continuous Mapping Theorem

If $g$ is continuous except on a set of limiting probability zero, applying
$g$ preserves convergence in distribution; it also preserves convergence in
probability or almost surely when starting with that mode. The discontinuity
condition matters: $1/n -> 0$, but the indicator of strict positivity stays
one rather than approaching the indicator at zero.

== Slutsky's Theorem

Slutsky's theorem says that if $A_n arrow.r^d A$ and $B_n arrow.r^p b$ for
a constant $b$, then $(A_n,B_n) arrow.r^d (A,b)$. Continuous mapping gives
limits $A+b$, $b A$, and, if $b!=0$, $A/b$ for the sum, product and ratio.
Independence is unnecessary. Two marginal distributional limits alone would
not determine a sum: $(X,X)$ and $(X,-X)$ for a symmetric sign have the
same marginals but different sums @vaart1998, Chapter 2.

For i.i.d. Bernoulli observations with $0<p<1$, let $hat(p)=overline(X)_n$.
By the weak law and continuous mapping, $hat(p)(1-hat(p)) arrow.r^p p(1-p)$.
Combining this with the CLT for the sample proportion gives

$ frac(sqrt(n)(hat(p)-p),sqrt(hat(p)(1-hat(p)))) arrow.r^d cal(N)(0,1). $

Define the ratio arbitrarily on all-zero or all-one samples: the total
probability $(1-p)^n+p^n$ vanishes for fixed interior $p$. This convention
does not make the statistic reliable near a boundary in a small sample.

== Stochastic Order Notation

For deterministic $a_n>0$, write $R_n=o_p(a_n)$ when $R_n/a_n arrow.r^p 0$.
Write $R_n=O_p(a_n)$ when for every $epsilon>0$ there is a finite $M$ such
that $P(abs(R_n)>M a_n)<epsilon$ for all sufficiently large $n$. This is a
probability bound, not a fixed bound on every sample path.

The CLT gives $overline(X)_n-mu=O_p(n^(-1/2))$ because a sequence converging
in law is bounded in probability. With positive variance this is not
$o_p(n^(-1/2))$: the rescaled limit is not zero. A useful rule is
$O_p(1)o_p(1)=o_p(1)$. Indeed, for $M>0$,

$ P(abs(A_n B_n)>epsilon) <= P(abs(A_n)>M)+P(abs(B_n)>epsilon/M). $

First choose $M$ to control the tight factor, then increase $n$ to control
the vanishing one.

== Delta Method

Suppose $sqrt(n)(T_n-theta) arrow.r^d Z$. Then $T_n arrow.r^p theta$.
Differentiability at $theta$ gives the exact decomposition

$ g(T_n)-g(theta)=(T_n-theta)(g'(theta)+r(T_n)), $

where $r(t) -> 0$ as $t -> theta$ and $r(theta)=0$. Multiply by $sqrt(n)$
and apply Slutsky to get the limit $g'(theta)Z$. In particular, for
$Z tilde cal(N)(0,v)$ the limiting variance is $g'(theta)^2 v$.

Returning to the i.i.d. Bernoulli example, take $g(p)=ln(p/(1-p))$. Then $g'(p)=1/(p(1-p))$. The scaled log-odds error thus
has limiting variance $1/(p(1-p))$ at fixed interior $p$, using the same
vanishing-event convention as above. This explains why a proportion near
zero can have small absolute error yet imprecise log odds.

If $g(t)=t^2$ and $theta=0$, the derivative vanishes. The first-order limit
is correctly zero but misses the interesting scale. For standard normal $Z$,

$ n T_n^2=(sqrt(n)T_n)^2 arrow.r^d Z^2 tilde chi^2_1. $

Continue with #link("../Statistics/Asymptotic_Statistics.pdf")[Asymptotic
Statistics] to see which limits are needed when a likelihood is evaluated
at a random parameter rather than a fixed one.

= References
#bibliography("references.bib", title: none)
