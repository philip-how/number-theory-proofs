# Pointwise signed factorial near-square cofactor exclusion

AI-assisted proof note. This replaces the fixed-power height restriction by an adaptive denominator criterion, which also rules out exponentially growing residuals for every t. The pointwise valuation-parity input is Ma Yicen's theorem; no abc is used. The cofactor must have the indicated shape.

Fix c=c₀a²>0 with c₀ squarefree and a positive integer, and a sign σ∈{−1,+1}. Let F=n!=KV² with K positive squarefree. Consider actual equations
```
F + σc = z²(Kt²+d),   z,t positive integers,   z>a.
```
For all sufficiently large n there are no such equations with d=0. For d≠0, assume 0<b=K|d|≤u²/2 for u=Kt, and define
```
D=u²+Kd, N=−σKc, X=KV, α=X+z√D,
L=(u+√D)/√b, q=floor(log(α/√|N|)/log L), J=ceil(q/2),
g=gcd(|d|,2Kt), G=gcd(K,d), Q=(|d|/g)^J.
```
If |d| divides 4Kt², Q may be replaced by |d|/g. Then a necessary condition is **both** GQ≥√K/(10√c) and t≤20c|d|Q².

Some consequences are:
- **All t:** for every fixed 0<γ<(log 2)², no such equation exists with |d|≤exp(γ n/log n), for any t≥1.
- **A second all-t range:** no such equation exists with |d|≤min(t^(1/4), exp((log t)²/(16 log F))), even without a fixed power lower bound on t.
- **Large t and larger residuals:** for fixed 0<δ≤1/2, no such equation exists with t≥F^δ and |d|≤t^(δ/2).

All logarithms are natural and each conclusion is pointwise for large n. This does not exclude arbitrary cofactors of shifted factorials.

## 1. Norm normalization and cancellation

First, log K=(log 2+o(1))n: for each fixed j≥1, primes p in (n/(j+1),n/j] exceed sqrt(n) for large n, so v_p(F)=j. The contribution of odd j≤R tends after dividing by n to Σ_{j≤R odd}(1/j−1/(j+1)) by PNT. The remainder p≤n/(R+1) contributes O(n/R). Let R→∞.

Use X=K V, u=Kt, B=Kd, b=|B|, N=−σKc, D=u²+B. A Bertrand prime p∈(n/2,n] gives p|K and p∤c for large n, so d=0 is impossible and if σ=−1 then N is positive nonsquare. Here |d|=exp(o(n)), so b≤u²/2 and D>0 uniformly for t≥1. The exact norm is X²−Dz²=N. Use the normalized pair of real embeddings α=X+z√D, α'=X−z√D. All algebra below also works for square D in the split algebra: retain both coordinates via the two evaluations at ±√D, which together are injective; their product is the nonzero norm. No nonsquare assumption is needed.

Set λ=u+√D, E=λ²/b, L=λ/√b, q=floor(log(α/√|N|)/log L), J=ceil(q/2). For q=2j take α_*=α E^(−j), N_*=N; for q=2j+1 take α_*=αλ E^(−j−1), N_*=−BN. This gives 1≤α_*/√|N_*|<L, with X_*,Z_*≥0 in α_*=X_*+Z_*√D, since the conjugate has modulus ≤α_*. In both parity cases |Z_*|≤3√|N_*|/√b: indeed 2√D |Z_*|≤√|N_*|(L+1) and (L+1)√b≤u+√D+√b≪√D under b≤u²/2. Thus Z_*≪√(c/|d|) for even q, and Z_*≪√(Kc) for odd q.

The essential cancellation: E^(−1)=(2Kt²+d−2t√D)/|d|. In coordinates (X/K,Z) multiplication by E^(−1) has matrix
```
(1/|d|) [[2Kt²+d, −2t(Kt²+d)], [−2Kt, 2Kt²+d]].
```
Every numerator is divisible by g, while multiplication by λ has integral matrix in the same coordinates. Hence Q=(|d|/g)^J satisfies x_*:=Q X_*/K∈Z, y_*:=Q Z_*∈Z. If |d| divides 4Kt², the trace of E is integral, so its monic norm-one quadratic relation and E^−1=Tr(E)−E imply that every integral power of E is in Z+ZE. In this case Q=|d|/g also suffices. In particular the normalized norm says
```
K(x_*²−t² y_*²) = d y_*² + Q² N_*/K.
```

**First criterion.** Suppose GQ<√K/(10√c).

If q is even, the right side is d y_*²−σ cQ², of absolute value at most 10cQ²<K by the sharp even-q Z_* bound. It must vanish because it is divisible by K. If y_*=0 then x_*=0, contradicting the norm. Otherwise X_*=u Z_*, yielding α_*=Z_*λ with normalized positive embedding L, contrary to the strict upper bound. Thus q is not even.

If q is odd, the right side is d y_*²+σ Kcd Q², so K|d y_*². Since K is squarefree, K/gcd(K,d)|y_*. But |y_*|≤3Q√(Kc)<K/G. Hence y_*=0.

**Second criterion.** Suppose t>20c|d|Q². For either parity,
```
|x_*²−t² y_*²| ≤ 10c|d|Q².
```
Indeed |Z_*|≤3√(Kc) (use |d|≥1 in the even case), and |N_*|≤K²c|d|. If y_*≠0, the nearest distinct integer square to (ty_*)² is at distance at least 2t−1, so x_*=t y_* and the forbidden normalized embedding L results. Thus y_*=0. This is incompatible with even q because then N_*=N is negative or positive nonsquare.

In both cases q is odd and α_* is positive rational with square N_*=σK²cd. Thus d=σc₀R², R a positive integer, and α_*=b(a/R). Reverse the normalization, putting k=(q−1)/2 and M=Kc, T=aKt/R:
α=(a/R)λ E^k=M^(−k)(T+√(T²+σM))^m, m=2k+1=q.
Precisely the same identity holds for both embeddings, even if D is square. Its real coefficient is X=M^(−k)P_m^σ(T;M), where
P_m^σ(T;M)=Σ_{j=0}^k binom(m,2j) T^(m−2j)(T²+σM)^j.

## 2. Elimination of the orbit

**Uniform odd-degree obstruction.** Descend first from arbitrary odd m to a prime degree. Let r≥3 be any prime divisor of m and j=m/r odd. Put α=T+√(T²+σM), β=T−√(T²+σM), and A=α^j/M^((j−1)/2), B=β^j/M^((j−1)/2). Then A>0, A>|B| (T>0 and radical positive), and AB=−σM, since αβ=−σM and j odd. The sum A+B is rational by symmetric binomial expansion, hence Y=(A+B)/2 is positive rational. Moreover A−B>0 and (A−B)^2/4=Y²+σM>0, giving A=Y+√(Y²+σM), B=Y−√(Y²+σM). By the original orbit identity and accounting for powers of M,
\[
 X=M^{-(r-1)/2}P_r^\sigma(Y;M).
\]
Thus it suffices to treat prime r with a bound uniform in r. This reduction works for both signs and even if the original square root is rational.

For the denominator, the power sums of α,β satisfy recurrence S_0=2,S_1=2T,S_{m+2}=2T S_{m+1}+σM S_m, since α+β=2T and αβ=−σM. For m≥1 the resulting coefficient formula is
\[
 S_m=\sum_{h=0}^{\lfloor m/2\rfloor}\frac{m}{m-h}\binom{m-h}{h}(\sigma M)^h(2T)^{m-2h}.
\]
One may verify directly by the recurrence or expand the generating series \(\sum_{m\ge1}S_m z^m/m=-\log(1-2Tz-\sigma M z^2)\) as a formal series, collecting terms. The integer factor m/(m−h) binom(m−h,h) equals binom(m−h,h)+binom(m−h−1,h−1) (second term zero if h=0). For m odd every exponent m−2h≥1, so dividing by 2 gives coefficient factor 2^(m−2h−1) times an integer. The leading coefficient in P_m is 2^(m−1), and the coefficient of the last linear monomial is m(σM)^((m−1)/2).

In the degree-r equation, P_r(Y;M)=M^((r−1)/2)X is integral. If an odd p has v_p(Y)<0, the leading term has unique smallest valuation r v_p(Y)<0, contradiction. At p=2, suppose v=v_2(Y)≤−2. The leading valuation is r−1+rv<0. Every lower monomial at index h≥1 has valuation at least (r−2h−1)+(r−2h)v+h v_2(M), exceeding the leading valuation by ≥−2h(1+v)≥2h. Again impossible. Hence Y has denominator dividing 2, independently of r. The same denominator bound holds directly for the original T before descent.

For the odd-prime forcing, let p be odd, p|K, p∤c, p≠r. Then v_p(M)=1 and p|X. From step 2, v_p(Y)≥0. If zero, the leading monomial is a p-unit and all lower ones divisible by p, contradicting the integral equation. Thus u=v_p(Y)≥1. The linear monomial has valuation (r−1)/2+u, since p∤r. A higher monomial of degree 2s+1 (s≥1) has valuation at least ((r−1)/2−s)+(2s+1)u, larger by s(2u−1)>0. Therefore the last term is unique lowest and
\[
 v_p(Y)=v_p(X)=\frac{v_p(F)+1}{2}.
\]
No p>r assumption is needed; only the single prime divisor r of the degree is removed. This single-prime loss of logarithmic valuation mass is O(n) uniformly in r because v_p(F)log p≤n log p/(p−1)≤n log 2, and excluding the fixed primes dividing 2c also costs O_c(n).

Finally, by Ma Yicen, [Weighted equidistribution of factorial prime valuations in fixed power bands, Theorem 1.1](https://arxiv.org/abs/2609.37460), odd-depth prime mass is (1/2+o(1))log F for all n→∞ (fixed residue 1 mod2, full power band [0,1]). Thus step 3 and denominator at most 2 give
\[
 \log Y\ \ge\ \tfrac12\sum_{p:v_p(F)\text{ odd},\ p\nmid 2cr}v_p(F)\log p-\log 2
 = (1/4+o(1))\log F,
\]
uniformly in r. On the other hand the explicit binomial unexpanded form
\[
 P_r^\sigma(Y;M)=\sum_{h=0}^{(r-1)/2}\binom r{2h}Y^{r-2h}(Y^2+\sigma M)^h
\]
has nonnegative summands and first term Y^r. Consequently
\[
 \log Y\le \frac{\log X}{r}+\frac{r-1}{2r}\log M
 \le \frac16\log F+O_c(n),
\]
since logX=(log F+log K)/2, log M=O_c(n) by Chebyshev, and r≥3. This contradicts the lower bound uniformly for sufficiently large n. No dependence on orbit size or degree remains.

For m=1 the comparison of the √D coefficients instead gives z=a/R≤a. Thus either adaptive criterion excludes the original equation.

## 3. Deducing the two uniform ranges

For the all-t range, b≤u²/2 follows automatically for large n from |d|≤exp(o(n)) and log K∼(log 2)n. Put f=log F. The original norm gives log α=(.5+o(1))f uniformly, because X=√(KF), z√D=√(X²−N) and N is fixed times K. Also log L≥.5log K−.5log|d| because t≥1. Thus q≤(1/log 2+o(1))log n, and
```
log(GQ)≤(J+1)log|d|≤(γ/(2log 2)+o(1))n < .5log K−log(10√c)
```
for sufficiently large n, proving exclusion by the first criterion.

For the second all-t range put l=log t. For t bounded, only |d|=1 is possible once n is large; this was already excluded. Along any hypothetical unbounded t sequence, the t^(1/4) cap and the original equation give l≤(.5+o(1))f and b≤u²/2. Also log L≥l−.5log|d|≥(1−1/64+o(1))l. Thus q≤(.5+o(1))f/[(1−1/64+o(1))l]. Since log|d|≤l²/(16f) and 2J≤q+1,
```
log(|d|Q²)/l ≤ (l/(16f))(q+2) ≤ (1/16)[.5/(1−1/64)+1]+o(1) < 1.
```
Again t>20c|d|Q² along this sequence, a contradiction.

For the large-t range put l=log t. Here l≥δ f and log|d|≤δ l/2, so b≤u²/2 for large n and log L≥(1−δ/4)l. The same size of α yields q≤(1/[2δ(1−δ/4)])+o(1). Since 2J≤q+1,
```
log(|d|Q²)/l ≤ (δ/2)(q+2) ≤ 1/[4(1−δ/4)]+δ+o(1) < 1.
```
The second criterion now applies. The [elementary concentration argument](factorial-valuation-parity-concentration.md) gives a separate quantitative almost-all valuation estimate, but the proof here uses the pointwise fixed-residue theorem.
