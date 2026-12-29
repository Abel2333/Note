#import "/templates/lib.typ": conf, EE
#set document(title: "Asymptotic Statistics: Consistency, Curvature, and Rates", author: "Abel Zhan")
#show: conf
#let V = math.op("Var")

= Consistency of Maximum Likelihood Estimators

Two questions are easy to confuse. Does maximizing the observed likelihood
locate the true parameter? If it does, how large is the remaining error?
The first question concerns a global comparison; the second concerns the
shape of the likelihood near its peak. A local expansion cannot by itself
rule out a better peak elsewhere.

We use independent identically distributed observations from a correctly
specified scalar model. Prerequisites are the score and Fisher information
from #link("Likelihood.pdf")[Likelihood], and the laws of large numbers,
CLT and Slutsky's theorem from
#link("../Probability/Convergence_and_Limit_Theorems.pdf")[Convergence and
Limit Theorems]. The assumptions below are sufficient, not minimal. See
@vaart1998, Chapters 2, 3 and 5, for a general treatment of extremum estimators.

== Sample and Population Objectives

Let $theta_0$ denote the true parameter. Define $m_theta(x)=ln f_theta(x)$,
$ell_n(theta)=sum_(i=1)^n m_theta(X_i)$ and

$ M_n(theta)=frac(ell_n(theta),n), quad M(theta)=EE_(theta_0) m_theta(X). $

For a fixed candidate, the sample objective is an average of observed log
scores. Its population counterpart averages over the true sampling law.

== Identifiability and KL Divergence

First suppose the densities share a common positive support and these
expectations are finite. The difference in expected log scores is

$ M(theta_0)-M(theta)=EE_(theta_0) ln(frac(f_(theta_0)(X),f_theta(X))) >= 0. $

Indeed, apply $-ln u >= 1-u$ to $u=frac(f_theta(X),f_(theta_0)(X))$, which has
mean one. Equality requires equal densities almost everywhere. This
difference is the Kullback-Leibler divergence. In an identifiable model,
distinct parameters give distinct laws, so $theta_0$ uniquely maximizes $M$.

== Uniform Convergence

A law of large numbers at a fixed $theta$ controls a single candidate.
The fitted parameter is selected *after* seeing the entire objective.
For example, on $[0,1]$ let $M(t)=-t$ and add a spike of height two at
$t_n=1-1/n$. Every fixed point eventually misses the spike, yet the
maximizers tend to one instead of zero.

Assume for each $epsilon>0$ with nonempty exterior that the separation
$delta=M(theta_0)-sup_(abs(theta-theta_0)>=epsilon) M(theta)$ is positive.
This follows, for example, from continuity and uniqueness on a compact
parameter space. Also assume a uniform law of large numbers:

$ D_n=sup_(theta in Theta) abs(M_n(theta)-M(theta)) arrow.r^p 0. $

== Proof of Consistency

For a measurable maximizer $hat(theta)_n$, add and subtract the two sample
objectives. Since $M_n(hat(theta)_n)>=M_n(theta_0)$,

$ 0<=M(theta_0)-M(hat(theta)_n)<=2 D_n. $

On $abs(hat(theta)_n-theta_0)>=epsilon$ the left difference is at least
$delta$. The probability of that event is bounded by $P(2 D_n>=delta)$,
which tends to zero. This proves consistency. An approximate maximizer
within $o_p(1)$ of the supremum of the *average* objective adds only that
error to the bound.

== Bernoulli Example

For Bernoulli success probability $p_0$ on a compact interval
$[a,1-a]$ with $0<a<1/2$ and $p_0$ in its interior,

$ M_n(p)-M(p)=(overline(X)_n-p_0) ln(p/(1-p)). $

The log odds are bounded on this interval, so the ordinary weak law gives
the required uniform convergence. On this compact interval the MLE is the
sample proportion clipped to the allowed range:

$ hat(p)_n = min(1-a, max(a, overline(X)_n)). $

On $[0,1]$ the MLE is simply $overline(X)_n$. On $(0,1)$ the log odds are
unbounded, so the same uniform convergence argument fails. The sample
proportion is still consistent by the weak law, but it maximizes the
likelihood on the open interval only when both outcomes occur. For all-zero
or all-one samples the supremum is not attained. Their combined probability
$(1-p_0)^n+p_0^n$ tends to zero for fixed $0<p_0<1$. Assigning any interior
value on those samples preserves consistency without making that value a
maximizer.

= Asymptotic Normality of Maximum Likelihood Estimators

== Regularity Conditions

Suppose $hat(theta)_n$ is consistent and $theta_0$ is interior. In a fixed
open neighborhood of $theta_0$ assume the following:

+ The log density has three continuous parameter derivatives almost surely.
  The absolute third derivative is bounded throughout the neighborhood by
  $B(X)$ with $EE_(theta_0) B(X)<infinity$.
+ The one-observation score $m'_(theta_0)(X)$ has mean zero and variance
  $I_0=I(theta_0)$, with $0<I_0<infinity$. The second derivative is integrable
  at the truth and $-EE_(theta_0) m''_(theta_0)(X)=I_0$. The information
  identity requires its own differentiation conditions.
+ With probability tending to one the fitted value is an interior maximum
  satisfying the score equation. The proof below concerns this event;
  changing a statistic on events of vanishing probability preserves its limit.

Write $U_n(theta)=ell_n'(theta)$ and $J_n(theta)=-ell_n''(theta)$.
Derivatives here are with respect to the parameter, not the observation.

== Convergence of Observed Information

At the truth the ordinary law of large numbers gives $frac(J_n(theta_0),n) arrow.r^p I_0$.
For any $t$ inside the neighborhood the mean value theorem gives

$ abs(frac(J_n(t)-J_n(theta_0), n)) <= abs(t-theta_0) 1/n sum_(i=1)^n B(X_i). $

The average on the right converges in probability to a finite constant.
For *every* point between $theta_0$ and $hat(theta)_n$, the first factor
is bounded by $abs(hat(theta)_n-theta_0)=o_p(1)$. Thus the normalized
curvature converges to $I_0$ along the entire segment, including the random
endpoint. Applying only a pointwise law at the fitted parameter would skip
this step.

== Taylor Expansion of the Score Function

The fundamental theorem of calculus gives an exact expansion. Set
$Delta_n=hat(theta)_n-theta_0$ and let

$ A_n=integral_0^1 frac(J_n(theta_0+t Delta_n),n) dif t. $

Then $0=U_n(hat(theta)_n)=U_n(theta_0)-n A_n Delta_n$.
For scalar continuous curvature the average equals the normalized curvature
at some intermediate point. The uniform curvature bound along the segment
implies $A_n arrow.r^p I_0$.

== Proof of Asymptotic Normality

Since $I_0>0$, division by $A_n$ is valid with probability tending to one.
The CLT for the independent scores
gives $frac(U_n(theta_0),sqrt(n)) arrow.r^d cal(N)(0,I_0)$. Slutsky now yields

$ sqrt(n) Delta_n = frac(U_n(theta_0),sqrt(n) A_n)
  arrow.r^d cal(N)(0,1/I_0). $

The limiting variance is $I_0/I_0^2$, not $1/I_0^2$: both the noise in
the score and the curvature contribute. The unscaled estimator converges
to a constant. A normal law with variance $1/(n I_0)$ is a large-sample
approximation, not a fixed limiting distribution. Convergence in law alone
does not establish convergence of second moments.

== Asymptotic Variance Estimation

The same curvature bound at the fitted endpoint gives $frac(J_n(hat(theta)_n),n) arrow.r^p I_0$. If $I$ is continuous
at the truth, $I(hat(theta)_n) arrow.r^p I_0$ as well. Either estimate of
*per-observation* information can serve as $hat(I)$ in

$ sqrt(n hat(I)) (hat(theta)_n-theta_0) arrow.r^d cal(N)(0,1). $

They need not agree on a particular sample. If the observed curvature is
zero or negative, the associated standard error is not usable. Check the
fit and the assumptions rather than taking an absolute value.

= Applications and Non-Regular Models

== Bernoulli Proportion and Log Odds

For Bernoulli observations with $0<p_0<1$, $I(p_0)=1/(p_0(1-p_0))$.
The result gives limiting variance $p_0(1-p_0)$ for $sqrt(n)(hat(p)-p_0)$,
just as the CLT for the sample mean does. For $g(p)=ln(p/(1-p))$, the
delta method multiplies this variance by $g'(p_0)^2$, giving
$1/(p_0(1-p_0))$. At $p_0=0.2$ these two variances are $0.16$ and $6.25$.
The log odds are undefined at sample endpoints; their combined probability
vanishes for fixed interior $p_0$. At a true boundary it does not.

== Estimation of the Normal Mean

For independent normal observations with known variance $sigma^2$, the score
is $frac(n(overline(X)-mu),sigma^2)$ and curvature is exactly $n/sigma^2$.
The fitted mean is normal with variance $sigma^2/n$ for every $n$ because
it is a linear combination of independent normals. The limit theorem gets
the same variance but is not needed for the exact statement. Estimating the
variance changes the finite-sample reference law for the standardized mean.

== Uniform Distribution with an Unknown Endpoint

Let $Y_n=max_i X_i$ for independent uniform observations on $[0,theta_0]$,
$theta_0>0$. For fixed $t>=0$ and $n>t$, independence gives

$ P(n(1-Y_n/theta_0)>t)=(1-t/n)^n -> exp(-t). $

Thus $n(1-Y_n/theta_0)$ converges in distribution to a unit exponential.
The error is $O_p(1/n)$: on the usual root-$n$ scale it collapses to zero.
With the closed endpoint convention, the likelihood is zero for $theta<Y_n$
and equals $theta^(-n)$ for $theta>=Y_n$. At $Y_n>0$ it jumps from zero to
its maximum $Y_n^(-n)$ rather than peaking at a zero of a smooth score.
A symmetric normal interval misses both the scale and the direction of the
error.

An exact alternative follows from $P(Y_n/theta_0 <= u)=u^n$ for
$0<=u<=1$. For $0<alpha<1$ the interval

$ [Y_n, Y_n/alpha^(1/n)] $

covers $theta_0$ with probability $1-alpha$: the lower endpoint never
exceeds the truth and the upper endpoint fails precisely when the ratio is
below $alpha^(1/n)$. Compare this with the Wald construction in
#link("Likelihood.pdf")[Likelihood] and the bias correction in
#link("Estimation_Theory.pdf")[Estimation Theory].

= References
#bibliography("references.bib", title: none)
