#import "/templates/lib.typ": conf, EE
#set document(title: "Estimation Theory: Comparing Estimators", author: "Abel Zhan")
#show: conf
#let V = math.op("Var")
#let mse = math.op("MSE")

= Introduction to Statistical Estimation

== A Motivating Example: Coin Tossing

A coin has an unknown probability $p$ of landing heads. We toss it five
times independently and get *heads, tails, heads, heads, tails*. Let $X_i$
be 1 if toss $i$ lands heads and 0 if it lands tails. Our observations are
therefore $(1, 0, 1, 1, 0)$.

Consider two rules for estimating $p$ from these same five tosses:

+ *Use only the first toss.* Report $X_1$ and ignore the other four tosses.
  Here the first toss was heads, so the estimate is $1$. Had it been tails,
  the estimate would be $0$, even if every later toss landed heads.
+ *Use all five tosses.* Count the heads and divide by five. Here the
  estimate is $(1+0+1+1+0)/5 = 3/5 = 0.6$.

== Sample Size and Repeated Sampling

*Keep tossing.* Suppose the sixth toss is tails. The fraction of heads
changes from $3/5$ to $3/6$, but the first toss is still heads. Even after
a million more tosses, the first rule will still report $1$ for this sample.

*Start a new experiment.* Set the previous results aside and toss the same
coin five more times independently. The first toss of this new experiment
might be tails. The first rule would then report $0$ for the new sample,
without changing its answer for the old one.

@coin-experiments compares the two rules on four sample runs.

#block(breakable: false)[
  #let divider = 0.75pt + rgb("#879DB2")
  #set figure.caption(position: bottom)
  #let outcomes = table(
    columns: (2.3fr, 1fr, 1fr, 1fr, 1fr, 1fr, 2fr, 2fr),
    align: center + horizon,
    inset: (x: 4pt, y: 5pt),
    stroke: 0.45pt + rgb("#CBD5DF"),
    fill: (x, y) => if y == 0 { rgb("#EAF1F7") }
      else if x == 1 { rgb("#E2F0FC") }
      else if y == 1 { rgb("#F4F7FA") },
    table.vline(x: 1, stroke: divider),
    table.vline(x: 6, stroke: divider),
    table.header(
      table.cell(rowspan: 2)[Experiment],
      table.cell(colspan: 5)[Toss Outcomes],
      table.cell(colspan: 2)[Estimates],
      [*1*], [*2*], [*3*], [*4*], [*5*], [*First only*], [*All five*],
    ),
    table.hline(stroke: divider),
    [1], [*1*], [0], [1], [1], [0], [1], [0.6],
    [2], [*0*], [1], [1], [0], [1], [0], [0.6],
    [3], [*1*], [1], [1], [0], [1], [1], [0.8],
    [4], [*0*], [0], [1], [1], [0], [0], [0.4],
  )

  #figure(
    outcomes,
    caption: [Four independent experiments with five tosses each (1 = heads,
      0 = tails). Read across a row for all five tosses in one experiment.
      Read down the highlighted column for the first toss of each experiment.],
  ) <coin-experiments>

  The four first-toss estimates average to $(1+0+1+0)/4=0.5$. The four
  fractions average to $(3/5+3/5+4/5+2/5)/4=0.6$. Neither average has to
  equal the unknown $p$ in just four experiments.
]

Let $X_(j,i)$ denote toss $i$ in experiment $j$. Write $n$ for the number
of tosses per experiment and $m$ for the number of independent experiments.
Here $n=5$ and $m=4$. The two averages below use different observations:

$ underbrace(frac(1,n) sum_(i=1)^n X_(1,i), "all tosses in row 1") = 3/5,
  quad underbrace(frac(1,m) sum_(j=1)^m X_(j,1), "first toss of each row") = 2/4. $

Each new row starts with heads with probability $p$. By the law of large
numbers, the average down the first column approaches $p$ as $m$ grows.
The original first entry stays $1$. Averaging down the column is a way to
study the rule across samples, not a step in applying it to one sample.

This note assumes expectation, variance and conditional probability. The last
two sections also use conditional expectation and differentiation. For the
underlying estimation theory see @casella2002, Chapters 6 and 7.

= Fundamentals of Point Estimation

The first row of @coin-experiments contains three heads in five tosses.
We know that exactly 60% of *these tosses* landed heads. Does the coin
have a 60% chance of landing heads on the next toss? We do not know.
Even a fair coin can produce three heads in five tosses.

== Parameters and Estimands

Consider one row at a time, writing $X_i$ for the outcome of toss $i$.
For a fair coin, $P(X_i=1)=0.5$. For a coin that favors heads, this
probability might be $0.7$. Both follow the same rule:

$ P(X_i=1)=p, quad P(X_i=0)=1-p. $

Each choice of $p$ specifies a different probability distribution for a
toss. Together these distributions form the *Bernoulli family*. The
*parameter* $p$ tells us which member describes our coin. We treat it as
fixed but unknown throughout the experiment.

Before we toss the coin, consider two questions:

+ What is the probability of heads on the next toss? By definition it is $p$.
+ What is the probability of heads on *both* of the next two tosses? Since
  the tosses are independent, we multiply their probabilities: $p dot p=p^2$.

We have not observed any data yet. We already know *how the two answers
are related*, even though we do not know either answer. For instance, if
$p$ were $0.7$, the second probability would be $0.49$. Squaring comes
from the probability model and the question we asked, not from the sample.

The quantity we want to learn is the *estimand*. In general, $theta$ denotes
a possible parameter value and $theta_0$ denotes the true one. We write
$tau(theta)$ for the rule that maps a parameter value to the quantity of
interest. The unknown number we seek is $tau(theta_0)$. For this coin,
$theta=p$: the first question uses $tau(p)=p$, the second $tau(p)=p^2$.
Changing the question changes the estimand without changing the coin.

== Statistics

Without knowing $p$, we can count the heads, $S=sum_(i=1)^n X_i$, or
calculate their fraction, $S/n$. Both are *statistics*: functions of the
sample that we can evaluate from the observations alone. The difference
$S/n-p$ is not a statistic in this problem. We know the fraction but would
need the unknown $p$ to calculate the error.

== Estimators and Estimates

Before tossing the coin, we decide to estimate $p$ by the fraction of heads.
A statistic used to estimate a target is an *estimator*. Capital letters
stand for outcomes we have yet to observe, so the estimator is random:

$ T(X_1,dots,X_n)=frac(1,n) sum_(i=1)^n X_i. $

#block(sticky: true)[After the experiment, lower-case letters $x_i$ stand for the actual results.
Applying the rule to those numbers gives an *estimate*:]

$ T(x_1,dots,x_5)=T(1,0,1,1,0)=frac(1+0+1+1+0,5)=0.6. $

The third row gives $0.8$ instead. The estimate changed; the estimator did
not. The last column of @coin-experiments shows four outputs of this same
rule.

=== Plug-in Estimation

Return to the question about two future heads. The probability is $p^2$,
but we cannot evaluate it from the five tosses because we do not know $p$.
Let $hat(p)=S/n$. Replacing $p$ in $p^2$ by $hat(p)$ gives the rule
$hat(p)^2$. This is *plug-in estimation*: we know the function $tau$,
so we can calculate $tau(hat(p))$ even though $tau(p)$ is unknown.

$ underbrace(p^2, "estimand") quad
  underbrace((S/n)^2, "estimator") quad
  underbrace((3/5)^2=0.36, "estimate") $

Imagine a second person knows the true probability is $0.7$ but keeps it
hidden from us. We can fill in the last two columns of @plug-in-comparison
using only the five tosses. Only after that person reveals $p$ can we fill
in the true values and check our errors.

#figure(
  table(
    columns: (1.7fr, 1.1fr, 1fr, 1.25fr, 1fr),
    align: (x, y) => horizon + (if x == 0 { left } else { center }),
    inset: (x: 4pt, y: 6pt),
    table.header([Question], [Estimand], [True value], [Estimator], [Estimate]),
    [One head in one toss], [$p$], [0.70], [$hat(p)$], [0.60],
    [One tail in one toss], [$1-p$], [0.30], [$1-hat(p)$], [0.40],
    [Two heads in two tosses], [$p^2$], [0.49], [$hat(p)^2$], [0.36],
    [Variance of one toss], [$p(1-p)$], [0.21], [$hat(p)(1-hat(p))$], [0.24],
  ),
  caption: [One sample, four targets. The true values use the hypothetical
    $p=0.7$. The plug-in estimates use $hat(p)=S/n$ evaluated at $S=3$, $n=5$.],
) <plug-in-comparison>

For two heads, our error on this sample is $0.36-0.49=-0.13$. If we had
seen four heads instead, we would have reported $0.8^2=0.64$. The true
probability of two future heads would still be $0.49$.

== Sampling Distributions

Now return to estimating $p$ itself. Suppose we run a new experiment with
a coin whose true probability of heads is $0.6$. We chose this probability
for the example; we did not infer it from the first row. If we repeat the
five-toss experiment, how often will the rule give exactly $0.6$?

That happens whenever three of the five tosses are heads. One particular
ordering, such as $(1,0,1,1,0)$, has probability $0.6^3 dot 0.4^2$ by
independence. There are $binom(5,3)=10$ ways to choose the three positions,
so the probability of reporting $0.6$ is $10 dot 0.6^3 dot 0.4^2=0.3456$.

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
    inset: (x: 4pt, y: 5pt),
    align: (x, y) => horizon + (if x == 0 { left } else { center }),
    table.header([Heads $k$], [0], [1], [2], [3], [4], [5]),
    [Estimate], [0], [0.2], [0.4], [0.6], [0.8], [1],
    [Probability], [1.024%], [7.680%], [23.040%], [34.560%], [25.920%], [7.776%],
  ),
  caption: [Read down each column: $k$ heads in five tosses give the estimate
    $k/5$. The last row shows how often each estimate occurs when $p=0.6$.],
) <coin-proportions>

@coin-proportions gives the *sampling distribution* of $T$: the possible
values of the statistic and their probabilities over fresh samples of the
same size at a fixed parameter. The four rows we saw earlier are examples,
not the full distribution. A single toss has only two possible values;
the fraction of heads in five tosses has six.

For any $n$ independent tosses with the same $p$, the count $S$ is binomial.
The same counting argument gives the distribution of $T=S/n$:

$ P_p(T=k/n)=binom(n,k) p^k (1-p)^(n-k), quad k=0,dots,n. $

== Standard Error

Suppose we use 100 tosses per experiment instead of five. The coin has not
changed, but the fractions we get from different experiments tend to be
closer together. The *standard error* (SE) measures this spread: it is the
standard deviation of the estimator across repeated samples.

For one toss, $X_i^2=X_i$, so $V_p(X_i)=p-p^2=p(1-p)$. For the fraction
of heads, dividing by $n$ divides the variance by $n^2$, and independence
lets us add the individual variances:

$ V_p(T) &= frac(1,n^2) V_p(sum_(i=1)^n X_i)
  = frac(1,n^2) sum_(i=1)^n V_p(X_i) = frac(p(1-p),n). $

#block(sticky: true)[Taking square roots gives two different measures of spread:]

$ op("SD")_p(X_i)=sqrt(p(1-p)), quad
  op("SE")_p(T)=sqrt(V_p(T))=sqrt(frac(p(1-p),n)). $

#figure(
  image("/assets/diagrams/coin_sampling_distribution.svg", width: 100%),
  caption: [Exact sampling distributions for $p=0.6$ (dashed line). Each
    blue stem shows the probability of one possible fraction of heads.
    Only the number of tosses per experiment changes.],
) <coin-spread>

In @coin-spread the tallest stem gets shorter as more fractions become
possible. To see the concentration, add up the probabilities from $0.5$ to
$0.7$, including both ends. With five tosses, only $3/5$ falls in this range.
With 20 tosses, any count from 10 to 14 heads qualifies. The probability
of landing in this range rises from 34.56% ($n=5$) to 74.69% ($n=20$) to
96.85% ($n=100$). The standard deviation of one toss stays near $0.490$
throughout.

In practice $p$ is unknown. Substituting the observed $3/5$ for $p$ gives
an *estimated* standard error of $sqrt(0.6 dot 0.4/5) approx 0.219$.
This does not mean our estimate missed the truth by $0.219$. If the true
$p$ happened to be $0.6$, this row's error would be zero, even though a
fresh row could give a different estimate.

== Methods of Estimation

How do we choose a rule in the first place? Suppose independent observations
are uniform on $[0,theta]$ and we want to estimate the upper endpoint.

=== Method of Moments

The *method of moments* equates sample moments with their model expectations.
Equating $overline(X)$ to $EE_theta X=theta/2$ and solving gives
$T=2 overline(X)$. This rule uses the center of the sample to infer its range.

=== Maximum Likelihood Estimation

Maximum likelihood instead chooses the parameter making
the sample density largest. With the closed endpoint convention this gives
$M=max_i X_i$. For observations $0.1,0.2,0.9$, the moment estimate $0.8$
even excludes the largest observation from the fitted support. The method of
construction alone does not settle which estimator has lower risk.

= Properties of Estimators

== Bias and Unbiasedness

#block(sticky: true)[The *bias* $b_theta(T)=EE_theta T-tau(theta)$ measures the systematic
error of a rule over repeated samples.
*Unbiasedness* means $b_theta(T)=0$ for every parameter value. Think of
sampling a fresh row of fixed length $n$. Before observing it, both rules
have the same expected value:]

$ EE_p X_1=1 dot p+0 dot (1-p)=p, quad
  EE_p[S/n]=frac(1,n) sum_(i=1)^n EE_p X_i=p. $

This equality is exact for every $n$; we do not need to run many experiments
to make a rule unbiased.

=== Bias of a Nonlinear Plug-in Estimator

Does squaring an unbiased estimate of $p$ give an unbiased estimate of
$p^2$? The target is now $p^2$, so we must subtract $p^2$, not $p$, when
computing bias. Using $hat(p)=S/n$ and the variance derived earlier,

$ EE_p[hat(p)^2] &= (EE_p[hat(p)])^2 + V_p(hat(p)) \
  &= p^2 + frac(p(1-p),n). $

For $0<p<1$ the extra term is positive. At $p=0.7$ and $n=5$, the average
estimate over repeated samples is $0.49+0.042=0.532$. The rule overestimates
by $0.042$ on average, even though it underestimated by $0.13$ in the first
row. A single error and a bias can have opposite signs.

== Variance and Mean Squared Error

Returning to the two original estimators of $p$, independence gives
$V_p(X_1)=p(1-p)$ and $V_p(S/n)=frac(p(1-p),n)$.

Under squared error, the risk is the mean squared error. Adding and
subtracting $EE_theta T$ inside the square gives, for finite second moments,

$ mse_theta(T) &= EE_theta[(T-tau(theta))^2] \
  &= V_theta(T)+b_theta(T)^2. $

The cross term vanishes because the centered estimator has mean zero.
For two unbiased rules the lower variance therefore gives the lower risk.

== Consistency

A sequence $T_n$ is *consistent* if for every $epsilon>0$,
$P_theta(abs(T_n-tau(theta))>epsilon) -> 0$. Vanishing MSE suffices:
this probability is at most $frac(mse_theta(T_n),epsilon^2)$. Now extend one
row by increasing $n$. The fraction of heads is consistent because its MSE
shrinks to zero. The first rule ignores every new toss. For example, if
$p=0.6$, its answer is either $0$ or $1$, so its error always exceeds $0.3$.
More generally, for $0<p<1$ choose $0<epsilon<min(p,1-p)$. Then
$P_p(abs(X_1-p)>epsilon)=1$ for every $n$. An unbiased estimator need not
be consistent.

== Comparison of Estimators

In the first example we trade bias for lower variance. In the second we
compare two unbiased rules that use different parts of the sample.

=== Estimation of the Normal Variance

For independent $cal(N)(mu,sigma^2)$ observations with both parameters
unknown and $n>=2$, put $Q=sum_i (X_i-overline(X))^2$. The normal sampling
law $Q/sigma^2 tilde chi^2_(n-1)$ follows by rotating the standardized
sample so one axis points along the constant vector. The other $n-1$
coordinates are independent standard normals whose squared lengths sum to
$Q/sigma^2$ @casella2002, Chapter 5. Thus $EE Q=(n-1)sigma^2$ and
$V(Q)=2(n-1)sigma^4$.

#block(sticky: true)[For $T_d=Q/d$, the bias is $((n-1)/d-1)sigma^2$. At $n=5$ the two common
choices give the following risks, scaled to remove the unknown variance.]

#table(columns: 4, align: center,
  table.header([Rule], [Bias / $sigma^2$], [Variance / $sigma^4$], [MSE / $sigma^4$]),
  [$Q/5$], [$-0.2$], [$0.32$], [$0.36$],
  [$Q/4$], [$0$], [$0.50$], [$0.50$],
)

Dividing by $n-1$ corrects the bias. Dividing by $n$ wins this particular
squared-error comparison. Neither statement establishes optimality among
all estimators.

=== Estimation of the Uniform Endpoint

#block(sticky: true)[For $theta>0$ and $0<=t<=1$, independence gives]

$ P_theta(M/theta <= t)=product_(i=1)^n P_theta(X_i<=t theta)=t^n. $

Differentiating and integrating yields $EE[(M/theta)^r]=n/(n+r)$ for
$r>=0$. Thus $M$ underestimates the endpoint on average, while
$U=frac((n+1)M,n)$ is unbiased. Using the first two moments,

$ V_theta(U)=theta^2/(n(n+2)), quad V_theta(2 overline(X))=theta^2/(3n). $

For $n>1$ the corrected maximum has smaller risk than the moment estimator.
Its standard error shrinks like $1/n$, not $1/sqrt(n)$. The support depends
on the endpoint, a detail that matters for information bounds below.

= Sufficiency and Completeness

== Sufficient Statistics

If we know that three of five tosses were heads, would learning their order
tell us more about $p$?

A statistic $S$ is *sufficient* if the conditional law of the sample given
$S$ can be chosen independently of $theta$. For independent tosses with a
common probability of heads, all orderings with the same count have the
same probability. Given $S=k$, each has conditional probability
$1/binom(n,k)$ whenever the conditioning event has positive probability.

== Fisher–Neyman Factorization Theorem

For dominated families, sufficiency is equivalent to writing the
joint density as $g_theta(S(x))h(x)$ with $h$ independent of $theta$
@casella2002, Chapter 6. For Bernoulli trials the product mass is
$p^S(1-p)^(n-S)$, so the factor depending on $p$ uses only the count and
we may take $h(x)=1$ on the binary sample space.

== Rao–Blackwell Theorem

For any square-integrable estimator $T$, let $T^*=EE_theta[T | S]$.
Sufficiency permits one rule not depending on the unknown parameter.
The tower property preserves its expectation. Total variance gives

$ V_theta(T)=V_theta(T^*)+EE_theta[V_theta(T | S)]. $

So conditioning cannot increase squared-error risk. In particular,
$EE[X_1 | S=k]=k/n$ by symmetry. Starting with the first trial recovers
the sample proportion without solving an optimization problem.

== Complete Statistics

A statistic is *complete* if $EE_theta a(S)=0$ for all $theta$ implies
$a(S)=0$ almost surely under every model law, for any integrable $a$.
For $0<p<1$, divide the zero expectation by $(1-p)^n$ and set $z=p/(1-p)$:

$ sum_(k=0)^n a(k) binom(n,k) z^k=0 quad "for every" z>0. $

A polynomial vanishing on an interval has all coefficients zero. Hence the
count is complete. More generally, if two functions of a complete statistic
are unbiased for the *same target* $tau(theta)$, their difference has mean
zero for every $theta$. Completeness then makes them equal almost surely.

== Lehmann–Scheffé Theorem

Suppose a square-integrable function of a complete sufficient statistic is
unbiased for $tau(theta)$. Conditioning any other square-integrable unbiased
estimator of that target on the statistic preserves its expectation by
Rao–Blackwell. By completeness the conditional estimate agrees almost surely
with the original function, and its variance cannot exceed the competitor's.
The function is therefore a uniformly minimum-variance unbiased estimator
(UMVU). In the coin example, $S/n$ is UMVU for $p$.
Equality requires zero conditional variance, giving
uniqueness up to null sets. Biased competitors are not covered.

= Efficiency and Information Bounds

== Cramér–Rao Lower Bound

For a differentiable scalar model with fixed support, let $U_n$ be the
derivative of the sample log-likelihood and $I(theta)$ the variance of one
observation's score. Assume independent identically distributed observations,
$0<I(theta)<infinity$, and interchange of differentiation and integration
for both normalization and $EE_theta T$. Differentiating normalization gives
$EE_theta U_n=0$, hence $V_theta(U_n)=n I(theta)$. For a square-integrable
estimator $T$ unbiased for $tau(theta)$, differentiating $EE_theta T=tau(theta)$ gives

$ tau'(theta)=EE_theta[T U_n]=op("Cov")_theta(T,U_n). $

Cauchy-Schwarz now gives the Cramer-Rao lower bound

$ V_theta(T) >= (tau'(theta))^2/(n I(theta)). $

== Finite-Sample Efficiency

Equality requires the centered estimator to be proportional to the score
almost surely. In the Bernoulli interior, $U_n=(S-n p)/(p(1-p))$ and
$I(p)=1/(p(1-p))$, so $S/n$ attains the bound for $tau(p)=p$.
This is finite-sample efficiency. The uniform example violates fixed support:
differentiating only inside the interval misses the moving boundary.

== Asymptotic Efficiency

For a regular estimator of a scalar parameter in a regular model, the
comparison can instead concern the limiting variance of the scaled error.
If $sqrt(n)(T_n-theta)$ converges in distribution to a centered normal law
with variance $1/I(theta)$, the estimator attains the asymptotic information
bound @vaart1998, Chapter 8. This does not imply unbiasedness at any fixed sample size.

Continue with #link("Likelihood.pdf")[Likelihood] for the information
identity and #link("Asymptotic_Statistics.pdf")[Asymptotic Statistics] for
the different rates of the proportion and the maximum.

= References
#bibliography("references.bib", title: none)
