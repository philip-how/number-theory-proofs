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

## 4. Stronger saturated denominator, rational near squares, and reduced slopes

The following addendum retains the exact orbit obstruction of §2 and strengthens the quantitative criteria of §1. In this section let \(c\ne0\) denote the **signed** fixed shift, i.e. \(c\) here replaces \(\sigma c\) in §§1–3. Let \(F=n!=KV^2\) with \(K\) positive squarefree, and suppose
\[
 F+c=z^2J_*,\quad J_*>0,\qquad h^2J_*=Kt^2+d,
\]
with \(z,h,t\) positive integers and \(d\in\mathbb Z\). No bound on the rational denominator \(h\) is assumed for the adaptive criterion. Put
\[
 X=hKV,\quad u=Kt,\quad B=Kd,\quad b=K|d|,\quad N=-Kh^2c,\quad D=u^2+B.
\]
For sufficiently large \(n\), \(d=0\) is impossible. More generally \(D\) cannot be square: \(D=Kh^2J_*\) would imply that \(K(F+c)=Kz^2J_*\) is a rational square (multiply by \((z/h)^2\)), whereas a Bertrand prime dividing \(K\) and not \(c\) has valuation exactly one in that integer. The same prime ensures \(N\) is either negative or positive nonsquare.

For \(d\ne0\), assume \(b\le u^2/2\), and define \(\lambda,E,L,\alpha,q,J\) as in §1, with the above scaled \(X,N\). Set
\[
 a_s=\frac{|d|}{\gcd(|d|,2Kt)},\qquad
 a_w=\frac{|d|}{\gcd(|d|,2t)},\qquad
 d_0=\frac{|d|}{\gcd(|d|,4Kt^2)}.
\]
For \(J\ge1\) put \(R_s=a_s d_0^{J-1}\), \(R_w=a_w d_0^{J-1}\), and put \(R_s=R_w=1\) for \(J=0\). These can be replaced by the larger denominators \(a_s^J,a_w^J\), respectively (or both by \(|d|^J\)). The trace-clipped bounds interpolate the two denominator cases of §1. Let \(G=\gcd(K,d)\).

**Adaptive rational criterion.** Each of the strict inequalities
\[
 G R_s<\frac{\sqrt K}{10h\sqrt{|c|}},
 \qquad\text{or}\qquad
 Kt>20|dc|h^2 R_w^2                                      \tag{4.1}
\]
forces, for all sufficiently large \(n\),
\[
 hV=tz,\qquad dz^2=h^2c.                                  \tag{4.2}
\]
In particular, if \(\gcd(h,z)=1\), then \(z^2\mid c\). This excludes every exterior prime-square owner \(z=p>n\) whenever \(p\nmid h\) and the indicated rational near-square profile meets either inequality. If the rational target is in lowest terms, \(\gcd(t,h)=1\), (4.2) forces \(h\mid z\); for an exterior prime \(z=p\) the only remaining possibility is the tautological scaling \(h=p,t=V,d=c\) (since \(h=1\) would give \(p^2\mid c\)). For \(h=1\), the second criterion is stronger than the second criterion of §1 by the factor \(K\) on its left, when using the stated denominator \(R_w\). The stronger odd-coordinate saturation is essential; the smaller \(R_s\) cannot automatically replace \(R_w\) in this second criterion.

**Trace denominators.** In the basis \(1,\sqrt D\), \(E^{-1}=(2Kt^2+d-2t\sqrt D)/|d|\) has coefficient denominator dividing \(a_w\). In coordinates \((X/K,Z)\) its matrix has denominator dividing \(a_s\) as proved in §1 (and the same holds for \(E\)). The trace \(\tau=4Kt^2/|d|+2\operatorname{sgn}d\) has denominator dividing \(d_0\), and \(d_0\) divides both \(a_s,a_w\). The monic norm-one relation gives
\[
 E^{-J}=U_J(\tau)-U_{J-1}(\tau)E,
\]
where \(U_0=1,U_1(T)=T,U_j(T)=T U_{j-1}(T)-U_{j-2}(T)\), integral polynomials of degree \(j\). It follows that \(R_s\) clears the scaled-coordinate matrix and \(R_w\) clears the ordinary basis coefficients of \(E^{-J}\). In odd normalization, the intermediate \(\alpha\lambda\) has both coordinates divisible by \(K\), since \(u,X,D\) are \(K\)-multiples:
\[
 \alpha\lambda=(uX+Dz)+(X+uz)\sqrt D.
\]
Thus after multiplication by \(E^{-J}\) in the ordinary basis, \(R_w X_*/K,R_w Z_*/K\) are both integers. In even normalization the scaled-coordinate matrix ensures \(R_w X_*/K,R_w Z_*\) are integers, since \(a_s\mid a_w\).

**First criterion.** Use the first argument of §1 with the shift of magnitude \(h^2|c|\) and denominator \(R_s\); its purely algebraic norm reduction and divisibility argument did not require the magnitude of the shift to be fixed. It makes the reduced element positive rational in odd state, and excludes even state.

**Improved second criterion.** For even \(q\), \(N_*=N\) and \(1\le\alpha_*/\sqrt{|N|}<L\) give the sharp estimate
\[
 |Z_*|\le \frac{\sqrt{|N|}(L+1)}{2\sqrt D}
  <2h\sqrt{|c|/|d|}.
\]
Indeed \(u/\sqrt D\le\sqrt2\) and \(\sqrt b/\sqrt D\le1\). With \(R=R_w\), the exact norm difference after dividing by \(K^2\) is
\[
 (R X_*/K)^2-(tRZ_*)^2 = R^2(B Z_*^2+N)/K^2.
\]
The left is a difference of integer squares, and the right has absolute value at most \(5h^2|c|R^2/K\). If \(R Z_*\ne0\), the second square root is at least \(t\), and the second inequality of (4.1) makes the right side smaller than \(t\), forcing equality of squares. This gives the forbidden \(\lambda\)-line with normalized embedding exactly \(L\). If \(Z_*=0\), a rational element with norm \(N\) is impossible.

For odd \(q\) both normalized coordinates have the stronger saturation above. Put \(Z_*'=Z_*/K\). The norm equation rearranges as
\[
 (R X_*/K)^2-(u R Z_*')^2
   =R^2(B (Z_*')^2+d h^2 c).
\]
Here \(|Z_*|<3h\sqrt{K|c|}\), so the right side has absolute value at most \(10|dc|h^2 R^2\). The second criterion makes it smaller than \(u\), so again any nonzero \(RZ_*'\) forces the forbidden \(\lambda\)-line. The only remaining possibility is positive rational \(\alpha_*\) in odd state.

**Exact cancellation of arbitrary rational scaling.** In either criterion, odd-state inversion yields the same orbit as in §1:
\[
 hKV=M^{-k} P_m^\sigma(T;M),\qquad
 M=h^2 K|c|,\quad \sigma=\operatorname{sgn}c,\quad
 m=2k+1=q,\quad T=Kt\,h\sqrt{|c|/|d|},
\]
with \(T\) rational positive and \(T^2+\sigma M>0\). The polynomial in §2 is homogeneous with weight 1 on \(T\) and weight 2 on \(M\). Set \(Y=T/h\). The power \(h^m\) from this homogeneity cancels \(h^{2k+1}\) exactly, giving
\[
 KV=(K|c|)^{-k} P_m^\sigma(Y;K|c|).
\]
This is the original, unscaled orbit, so §2 excludes every \(m\ge3\) uniformly, without any hypothesis on \(h\) or its prime support. If \(m=1\) then \(\alpha=\sqrt{|h^2 c|/|d|}\lambda\), giving (4.2).

### All heights and reduced slopes

Let
\[
 B_0=\frac{|d|}{\gcd(|d|,t)},\qquad A_0=\frac{t}{\gcd(|d|,t)},
\]
so \(|d|/t=B_0/A_0\) in lowest terms. The following all-height result concerns the **numerator of the residual slope**, not its absolute magnitude. Fix \(\gamma\ge0\) with \(\gamma<(\log2)/2\), and fixed \(\varepsilon>0\) such that \((\log2)^2-2\gamma\log2-\varepsilon>0\). Suppose
\[
 \log h\le\gamma n+o(n),\qquad
 \log B_0\le\big((\log2)^2-2\gamma\log2-\varepsilon\big)
                         \frac{n}{\log n}.                 \tag{4.3}
\]
Then for every \(t\ge1\) the second inequality of (4.1) holds at sufficiently large \(n\), and (4.2) follows.

Indeed \(b/u^2=|d|/(Kt^2)\le B_0/K\to0\). Both \(a_w,d_0\le B_0\), hence \(R_w\le B_0^J\). Also
\[
 L\ge \frac u{\sqrt b}
 =\sqrt{\frac{Kt}{|d|/t}}\ge\sqrt{K/B_0}.
\]
The ratio \(\alpha/\sqrt{|N|}\le2\sqrt{F/|c|}+1\) is independent of \(h\), so \(q\le(1/\log2+o(1))\log n\) as in §3, uniformly in \(t,h,d\) satisfying (4.3). Therefore
\[
 \log\!\left(20|c|h^2\frac{|d|}{t}R_w^2\right)
 \le O_c(1)+2\log h+(q+2)\log B_0
 \le(\log2-\varepsilon/\log2+o(1))n<\log K.
\]
This proves the criterion. In particular \(h=\exp(o(n))\) permits the original absolute-residual coefficient \((\log2)^2-\varepsilon\), now for the reduced numerator \(B_0\). For unscaled cofactor, every integral residual \(d=st\) with \(0<|s|\le\exp(((\log2)^2-\varepsilon)n/\log n)\) is included, as is every fixed rational slope \(d/t\) (integral \(d\)), even if \(t\) and hence \(|d|\) are enormous.

### Moving factorial normalization and signed shifts

The same adaptive criteria and orbit classification remain valid for a normalized factorial \(F=n!/C_n=KV^2\), where \(C_n\mid n!\), \(\log C_n=o(n\log n)\), and \(\log\operatorname{sf}(C_n)\le n^\beta\) for a fixed \(0\le\beta<1/3\). Here \(\operatorname{sf}\) is the odd-valuation squarefree kernel. Also allow a moving signed nonzero integer shift \(c=c_n\) satisfying \(\log|c_n|=o(n\log n)\) and \(\log\operatorname{rad}(c_n)\le n^\gamma\) for fixed \(0\le\gamma<1/3\). There is no bound on \(h\) for the adaptive version.

First, \(\log F\sim\log(n!)\) and \(\log K=(\log2+o(1))n\), because the odd-valuation kernels of \(F\) and \(n!\) can differ only at primes of \(\operatorname{sf}(C_n)\), of total log mass \(O(n^\beta)\). Since \(\log\operatorname{rad}(c_n)=o(n)\), there is a prime \(\ell\mid K\) with \(\ell\nmid c_n\); thus \(D\) square or \(d=0\) remains impossible, and even rational normalization is excluded.

The algebra of both adaptive criteria is unchanged. Cancel \(h\) by homogeneity as above, then descend from any odd \(m\ge3\) to a prime degree \(r\mid m\) exactly as in §2; its denominator bound and odd-prime forcing require only \(p\mid K,\ p\nmid 2c_n r\). Put \(\beta_0=\max(\beta,\gamma)<1/3\), and choose \(\delta>0\) with \(\beta_0+\delta<1/3\). Exclude from the odd-valuation prime set of \(n!\) the union of supports of \(\operatorname{sf}(C_n)\) and \(\operatorname{rad}(c_n)\). By the published [pointwise valuation mass theorem and its restricted-power-band refinement](factorial-valuation-mass-pell-primitivity.md), the odd-valuation mass of all primes \(p\le n^{\beta_0+\delta}\) is \(((\beta_0+\delta)/2+o(1))\log(n!)\). The union's primes above that cutoff cost at most \(n/(n^{\beta_0+\delta}-1)\) times the union's logarithmic radical, hence \(O(n^{1-\delta})=o(\log(n!))\). At every surviving prime parity of \(v_p(F)\) agrees with \(v_p(n!)\), and the aggregate valuation reduction by \(C_n\) costs at most \(\log C_n=o(\log(n!))\). The further excluded prime \(r\) and prime 2 cost \(O(n)\), independently of \(r\). It follows that the odd valuation mass forcing in the prime-degree equation is at least
\[
 \left(\frac{1-\beta_0-\delta}{2}-o(1)\right)\log F
 >\left(\frac13+\delta'\right)\log F
\]
for some fixed \(\delta'>0\). Thus §2 gives \(\log Y>(1/6+\delta'/3)\log F\), whereas its upper bound is \((1/6+o(1))\log F\) since \(\log(K|c_n|)=o(\log F)\). Contradiction, so only \(m=1\) remains and (4.2) holds with \(c=c_n\). An actual exterior prime \(p>n\) cannot divide \(c_n\), since \(p\nmid F\) and \(p\mid F+c_n\).

For example if additionally \(\log |c_n|+2\log h\le\eta n+o(n)\) for fixed \(0\le\eta<\log2\), then the all-height reduced-numerator bound (4.3) is replaced by
\[
 \log B_0\le\big((\log2)^2-\eta\log2-\varepsilon\big)n/\log n,
\]
with positive coefficient. The same estimates yield the second criterion automatically. These are strengthened profile restrictions on the exact actual cofactor, not claims about arbitrary exterior owners.
