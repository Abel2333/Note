#import "/templates/lib.typ": conf, EE
#set document(title: "Likelihood: Theory, Estimation, and Properties", author: "Abel Zhan")
#show: conf

= Fundamentals of Likelihood

Eight successes in ten independent trials are compatible with many success
probabilities. Which values of $p$ does this sample support most strongly?
How much less support is there for a fair coin? The first question leads to
estimation, the second to likelihood ratios. Neither asks for the probability
that a parameter value is true.

We assume basic mass functions, densities and differentiation. For the
sampling distribution of an estimator and ways of comparing two rules, see
#link("Estimation_Theory.pdf")[Estimation Theory]. The general likelihood
and inference framework follows @casella2002, Chapters 7 to 10.

== Likelihood Function

Let $f_theta$ denote a mass function or a density with respect to a common
reference measure. For an independent identically distributed sample with
observed values $x=(x_1,dots,x_n)$, the likelihood is

$ L_n(theta;x)=product_(i=1)^n f_theta(x_i). $

Without independence use the joint density, not a product of marginals.

== Likelihood and Probability
For fixed $theta$ the joint law describes repeated samples. For fixed $x$
the same expression compares candidate parameters. It need not integrate
to one over $theta$. For continuous data we compare densities: a single
exact sample typically has probability zero under every candidate.

For the observed sequence, $L_n(p)=p^8(1-p)^2$. Recording only the count
multiplies this by $binom(10,8)$, independent of $p$. This changes neither
the maximizer nor the ratio

$ frac(L_n(0.8),L_n(0.5)) = frac(0.8^8 dot 0.2^2,0.5^10) approx 6.87. $

This ratio measures relative support, not posterior odds. Comparing different
models requires a common data representation and consistent normalizations.

== Maximum Likelihood Estimation

A maximum likelihood estimate (MLE) is any $hat(theta)$ attaining the
supremum over the allowed parameter set $Theta$. It may not exist or be
unique. A candidate must be compared with all other allowed parameters,
including any endpoints in the model.

== Log-Likelihood Function

Since the logarithm is strictly increasing, with $ln 0=-infinity$,

$ ell_n(theta)=ln L_n(theta)=sum_(i=1)^n ln f_theta(x_i), quad
  hat(theta) in limits(arg max)_(theta in Theta) ell_n(theta). $

Summing log densities avoids multiplying tiny probabilities and makes
independent contributions easy to differentiate. For a scalar parameter,
the *score* is $U_n(theta)=ell_n'(theta)$. A differentiable interior maximum
has zero score. A zero score is only a candidate: check curvature, boundaries,
constraints and other maxima. Good in-sample fit alone does not ensure good
predictions on new data.

= Maximum Likelihood Estimation for Common Distributions

== Bernoulli Distribution

For $x in {0,1}$ the mass is $p^x(1-p)^(1-x)$. Write $k=sum_i x_i$.
For $0<p<1$,

$ ell_n(p)=k ln p+(n-k)ln(1-p), quad U_n(p)=k/p-(n-k)/(1-p). $

When $0<k<n$, the score vanishes at $hat(p)=k/n$ and the second derivative
$-k/p^2-(n-k)/(1-p)^2$ is negative. For $k=0$ or $k=n$ the likelihood is
monotone. The endpoint estimate exists on $[0,1]$ but not on $(0,1)$.
The sample with eight successes therefore gives $hat(p)=0.8$.

== Poisson Distribution

For nonnegative integer $x$ and $lambda>0$, the mass is
$exp(-lambda) lambda^x / (x!)$. With equal unit exposures,

$ ell_n(lambda) &= (sum_i x_i) ln lambda-n lambda-sum_i ln(x_i!), \
  U_n(lambda) &= frac(sum_i x_i,lambda)-n. $

For a positive total, the score changes from positive to negative at
$hat(lambda)=overline(x)$. For an all-zero sample the supremum occurs as
$lambda$ decreases to zero; the degenerate Poisson law at zero attains it
if included in the model.

== Normal Distribution

For independent normal data, use $v=sigma^2>0$ as the variance parameter:

$ ell_n(mu,v)=-n/2 ln(2 pi v)-frac(1,2v) sum_i (x_i-mu)^2. $

For any fixed $v$, the derivative in $mu$ is $frac(n(overline(x)-mu),v)$.
The unique maximum is at $hat(mu)=overline(x)$. Put
$Q=sum_i(x_i-overline(x))^2$. Substitution gives the profile derivative

$ frac(d,d v) ell_n(overline(x),v)=-n/(2v)+Q/(2v^2). $

If $Q>0$ this changes sign at $hat(v)=Q/n$. If $Q=0$, the likelihood
is unbounded as $v$ decreases to zero. Under repeated sampling
$EE Q=(n-1)v$. For $n>=2$, dividing by $n-1$ removes the bias but does
not maximize this likelihood. #link("Estimation_Theory.pdf")[Estimation Theory] compares the
two rules under squared error.

== Exponential Distribution

#block(sticky: true)[For waiting times $x>=0$ with density $lambda exp(-lambda x)$, $lambda>0$,]

$ ell_n(lambda)=n ln lambda-lambda sum_i x_i, quad
  U_n(lambda)=n/lambda-sum_i x_i. $

With positive total waiting time, strict concavity gives
$hat(lambda)=1/overline(x)$. The estimated *mean* waiting time is
$overline(x)$, not its reciprocal. If all observations are zero, the
likelihood increases without bound as the rate increases.

== Uniform Distribution

Use the density $1/theta$ on $[0,theta]$ and zero elsewhere, with $theta>0$.
For nonnegative observations with $m=max_i x_i>0$,

$ L_n(theta)=cases(theta^(-n) & "if " theta>=m, 0 & "if " theta<m.) $

The feasible branch is strictly decreasing, so $hat(theta)=m$. Dropping
the support indicator would remove precisely the constraint that determines
the estimate. The score on the smooth part never vanishes. The closed
endpoint convention matters for attaining this maximum.

= Fisher Information

== Score Function

For one observation write $s_theta(x)=partial_theta ln f_theta(x)$.
The score measures the local slope of the log-likelihood. For independent
observations the sample score $U_n(theta)=sum_i s_theta(X_i)$ adds their
contributions. A zero sum need not mean that each contribution is zero.

== Definition of Fisher Information

The Fisher information in one observation is $I(theta)=EE_theta[s_theta(X)^2]$.
Squaring prevents positive and negative slopes from canceling. Under the
conditions below, the mean score is zero, so this second moment is also a variance.

== Information Identity

Assume common positive support and twice
differentiable densities there. Suppose we may differentiate normalization
twice under the integral, and all expectations below exist. Local integrable
bounds on the first two density derivatives are one sufficient justification.
Use sums for discrete data.

Since $partial_theta f_theta=f_theta s_theta$, differentiating
$integral f_theta(x) dif x=1$ gives $EE_theta s_theta(X)=0$. Differentiating
again gives

$ 0=integral f_theta(x)(s_theta(x)^2+partial_theta s_theta(x)) dif x. $

#block(sticky: true)[Consequently the variance of the score equals the expected negative curvature:]

$ I(theta)=EE_theta[s_theta(X)^2]=-EE_theta[partial_theta^2 ln f_theta(X)]. $

== Expected and Observed Fisher Information

Independence and zero mean remove cross terms in the squared sample score.
The *expected sample information* is $n I(theta)$; the *observed information*
$J_n(theta)=-ell_n''(theta)$ depends on the actual data. For a vector parameter
replace the squared score by the outer product $s_theta s_theta^top$ and the
second derivative by the Hessian. The inverse is then a matrix inverse.

For Bernoulli observations, $s_p(X)=(X-p)/(p(1-p))$, so
$I(p)=1/(p(1-p))$. For the uniform endpoint, the interior log derivative
is $-1/theta$ almost surely, not mean zero. The moving boundary invalidates
the differentiation step. The information identity is not automatic.

= Asymptotic Properties of the MLE

== Consistency

Identifiability means distinct parameter values give distinct probability
laws, not that their densities differ at every point. Consistency means
$hat(theta)_n arrow.r^p theta_0$: the chance of missing the true value by
more than any fixed tolerance tends to zero. One sufficient route is a
well-separated population maximum and uniform convergence of the average
log-likelihood to its expectation.

== Asymptotic Normality

Consistency alone does not give a rate. For regular MLE inference we also
need an interior solution, positive finite
information and control of local curvature. Under the sufficient conditions
proved in #link("Asymptotic_Statistics.pdf")[Asymptotic Statistics],

$ sqrt(n)(hat(theta)_n-theta_0) arrow.r^d cal(N)(0,frac(1,I(theta_0))). $

Here $theta_0$ is the true parameter. This suggests a normal approximation
with standard error $1/sqrt(n I(theta_0))$ for the unscaled estimator.
The latter converges to a constant, not to a normal law of fixed positive
variance. The uniform maximum has a different rate and a one-sided limit.

= Confidence Intervals

== Standard Error Estimation

The unknown $theta_0$ cannot appear in a reported standard error. If $I$ is
continuous at the truth, consistency gives $I(hat(theta)_n) arrow.r^p I(theta_0)$.
Under local curvature control, $frac(J_n(hat(theta)_n),n)$ has the same limit.
The second assertion needs more than a pointwise law of large numbers,
because the evaluation point is random.

#block(sticky: true)[The two plug-in options are]

$ hat(op("SE"))_"exp"=1/sqrt(n I(hat(theta)_n)), quad
  hat(op("SE"))_"obs"=1/sqrt(J_n(hat(theta)_n)). $

Use a positive information estimate. The observed curvature already sums
all observations; multiplying it by $n$ again would understate uncertainty.

== Wald Confidence Interval

Write $s_n$ for either estimated standard error. Since $s_n$ tends to zero
in probability, first rescale it. Both information estimates above give

$ sqrt(n) s_n arrow.r^p frac(1,sqrt(I(theta_0))) > 0. $

The denominator now has a nonzero limit. Combining this with asymptotic
normality of the numerator by Slutsky's theorem gives

$ frac(hat(theta)_n-theta_0,s_n)
  = frac(sqrt(n)(hat(theta)_n-theta_0),sqrt(n) s_n)
  arrow.r^d cal(N)(0,1). $

Let $z$ be the
$1-alpha/2$ standard normal quantile, with $0<alpha<1$. Then

$ P_(theta_0)(-z <= (hat(theta)_n-theta_0)/s_n <= z) -> 1-alpha. $

Solving the inequalities for $theta_0$ yields the random Wald interval

$ C_n=[hat(theta)_n-z s_n, hat(theta)_n+z s_n]. $

Across repeated samples the proportion of intervals covering the fixed
truth approaches $1-alpha$. This does not assign probability $1-alpha$ to
the fixed parameter after a particular interval has been observed.

== Limitations of the Wald Interval

With $k=8$, $n=10$, both information formulas give
$s_n=sqrt(0.8 dot 0.2/10) approx 0.1265$ at the fit. The nominal 95% Wald
interval is $0.8 plus.minus 1.96 dot 0.1265$, approximately $[0.552,1.048]$.
The impossible upper endpoint is a warning about the symmetric approximation.
At ten successes the naive plug-in variance even vanishes. Clipping cannot
repair coverage for true probabilities already in $[0,1]$. A score interval
or inversion of a likelihood-ratio test uses a different acceptance region.

= Likelihood Ratio Tests

== Neyman–Pearson Lemma

For two fully specified laws compare $frac(L_n(theta_0),L_n(theta_1))$.
Rejecting for a small ratio favors the alternative. Among tests with null
rejection probability at most $alpha$, the likelihood-ratio rule calibrated
to size $alpha$ maximizes power at that particular alternative; randomization
at the cutoff may be needed for discrete data @casella2002, Chapter 8.
This is not a claim of uniform optimality for arbitrary composite alternatives.

== Generalized Likelihood Ratio Test

#block(sticky: true)[For a restricted set $Theta_0 subset Theta$, compare the best fits:]

$ Lambda=frac(sup_(theta in Theta_0) L_n(theta),sup_(theta in Theta) L_n(theta)),
  quad D=-2 ln Lambda. $

When both maxima exist, $D=2(ell_n(hat(theta))-ell_n(hat(theta)_0))$,
where $hat(theta)_0$ is the *restricted fit*, not necessarily a known
parameter. Large values of $D$ indicate a substantial loss of fit under
the restriction. A rejection threshold requires a reference distribution.

== Wilks' Theorem

Under the null in a regular identifiable fixed-dimensional
model with nonsingular information and a smooth interior null submodel,
Wilks' theorem gives $D arrow.r^d chi^2_r$, with
$r=dim(Theta)-dim(Theta_0)$ @vaart1998, Chapter 16. Boundary points or
unidentified parameters can invalidate this calibration.

For eight successes, testing $p=0.5$ against unrestricted $p$ gives
$D approx 2 ln(6.87) approx 3.85$ with one restriction. At this small sample size,
compare with the exact null law: counts at least as extreme by this statistic
are $0,1,2,8,9,10$, with combined probability $112/1024 approx 0.109$.
The asymptotic 5% cutoff near $3.84$ would give a different decision.

= Model Selection

For fits to the same observations with comparable maximized log-likelihoods
and $k$ free parameters, smaller values are preferred. Both criteria balance
fit against complexity, but the penalties answer different questions.

== Akaike Information Criterion (AIC)

$ op("AIC")=-2 ell_n(hat(theta))+2k. $

AIC estimates relative expected predictive discrepancy @akaike1974.
The classical $2k$ correction uses the information identity in a regular,
correctly specified model of fixed dimension. Under misspecification, score
variance and expected negative curvature can differ, so the correction need
not be $2k$.

== Bayesian Information Criterion (BIC)

$ op("BIC")=-2 ell_n(hat(theta))+k ln n. $

BIC approximates minus twice the log marginal likelihood up to terms bounded
in probability @schwarz1978. The usual derivation assumes fixed dimension,
a regular interior optimum with nonsingular information, and a prior density
continuous and positive near the limiting optimum. For $ln n>2$ its penalty
per parameter exceeds AIC's. Consistently selecting a true model also
requires that the candidate set contain one and that competing models be
distinguishable. Neither criterion is a significance test or a guarantee of
good fit.

For the next step, read #link("../Probability/Convergence_and_Limit_Theorems.pdf")[Convergence
and Limit Theorems] and then #link("Asymptotic_Statistics.pdf")[Asymptotic
Statistics] for the proof behind the Wald approximation.

= References
#bibliography("references.bib", title: none)
