# Growing factorial-interval banks: a quantitative support theorem and rough-cofactor exclusion

This strengthens the [bounded-bank support theorem](factorial-short-blocks-yudin-question-8-2.md) from a fixed number of factorial intervals to a growing number. It also excludes substantially more complicated exact representations of rough shifted-factorial cofactors. It does **not** exclude unrestricted singleton square divisors of a fixed \(n!+c\); Erdős #1102 remains open.

An interval bank is a rational product of powers of consecutive positive integer labels in at most \(K\) intervals, with signed integral exponents constant on each interval. Its \(r\)-reduced support is the set of labels whose combined exponent is nonzero modulo the fixed integer \(r\ge2\); write \(S\) for its cardinality and \(M\) for the maximum endpoint. For a positive rational number, \(D_r\) denotes its unique positive integer representative modulo rational \(r\)-th powers with prime exponents in \(\{0,\ldots,r-1\}\).

**Theorem 1 (growing support bound).** Fix \(r\ge2\), \(0<\varepsilon<1/3\), and put \(L=\log M\). There is \(\kappa_{\varepsilon,r}>0\) such that if a bank is a rational \(r\)-th power and
\[
 K\le \kappa_{\varepsilon,r}\,
 \frac{\min\{L^{3\varepsilon},\ L^{2/5+3\varepsilon/5}/(\log L)^{1/5}\}}{\log\log L},
 \tag{1}
\]
then \(S<\exp(L^{2/3+\varepsilon})\) for all sufficiently large \(M\).

**Theorem 2 (rough-cofactor exclusion).** Fix \(r\ge2\), \(\gamma_0,C_0>0\), and \(0<\delta<1/2\). Suppose \(Q\) is a positive integer with no prime divisor at most \(n\), and
\[
 \log Q\le C_0 n\log n,\qquad \log D_r(Q)\ge n^{\gamma_0}.
\]
For sufficiently large \(n\), its \(r\)-power class cannot be represented by an interval bank of endpoint height at most \(\exp((\log n)^{3/2-\delta})\) with
\[
 K\le \kappa_{\delta,r}
 \frac{\min\{(\log n)^{2\delta},\ (\log n)^{3/5}/(\log\log n)^{1/5}\}}
 {\log\log\log n},
 \tag{2}
\]
where the positive constant can depend on the fixed parameters. At polynomial endpoint height the second term alone suffices, i.e. \(K\ll(\log n)^{3/5}/((\log\log n)^{1/5}\log\log\log n)\) with sufficiently small constant.

**Uniform explicit form of the support theorem.** In fact, putting \(Z=K\log\log(K+3)+\log\log(M+e^e)\), one has for every rational \(r\)-th power bank
\[
 \log(2+S)\ll_r K\log(K+2)+(L^2 Z)^{1/3}
       +Z^{5/3}(\log(Z+2))^{1/3}. \tag{3a}
\]
In particular, for fixed \(K,r\), the earlier subpower support bound improves to \(\exp(O_{K,r}((\log M)^{2/3}(\log\log M)^{1/3}))\).

Theorems 1–2 and (3a) are unconditional under their stated hypotheses. As one application, for an actual owner \(p^2\mid n!+c\), fixed positive squarefree \(c\), the normalized cofactor \(Q=(n!/c+1)/p^2\) is \(n\)-rough for large \(n\) (since \(p>n\) and \(n!/c\) is divisible by every prime at most \(n\)). If it satisfies the displayed kernel-height lower bound, Theorem 2 excludes this growing exact class of representations. For example the usual ABC conjecture implies that lower bound for fixed \(c\) and \(0<\gamma_0\le1\), by the radical-deficit estimate: applied to \(n!+c\), ABC gives \(\log\operatorname{rad}(n!+c)\ge(1-o(1))\log(n!)\) (the radical of \(n!\) contributes \(O(n)\)); the log-mass of primes of exact valuation one is then \(\ge 2\log\operatorname{rad}(n!+c)-\log(n!+c)=(1-o(1))n\log n\). Removing \(c\) and a prime square does not destroy that mass beyond a bounded contribution. This application is conditional on the indicated radical bound, not an unconditional assertion of the entire cofactor hypothesis.

The new ingredients are a uniform quantitative floor-jump argument with only \(\exp(O(K\log K))\) scale loss, and a one-phase specialization of the MRSTT reciprocal prime estimates with the error saving made explicit. Independent AI mathematical audits passed; no human referee or priority claim.

## 1. Quantitative floor measure

Reduce the bank exponents modulo \(r\). The resulting nonzero support consists of at most \(O(K)\) disjoint intervals, each of weight \(1,\ldots,r-1\); signed endpoint coefficients give the first-floor sum
\[
 F(t)=\sum_i c_i\lfloor e_i/t\rfloor\bmod r,
 \qquad c_i\not\equiv0\bmod r,\quad 0<e_i\le M.
\]
Merge equal endpoints and omit the endpoint zero. For clarity replace \(K\) by an absolute constant multiple if necessary, so the number of endpoints is at most \(2K\). Let any base \(X\le S\) be given. We show that some scale
\[
 X\exp(-O(K\log(K+2)))\le Y\le X
 \tag{3}
\]
has a set of measure \(\gg (K+2)^{-O(1)}Y\) on \([Y/2,Y]\) where \(F(t)\ne0\).

Use
\[
 H_0=1000(K+1)^2,\quad \theta=[10^5(K+1)^2H_0]^{-1},
 \quad L_0=2^{2K+20}(K+1)^2H_0,\quad \rho=\theta/[100(K+1)].
\]
Let \(\tau=\rho/[C_1(K+1)^2]\) for a sufficiently large absolute \(C_1\), \(D=\lceil1/(2\tau)\rceil+1\). The \(2K+1\) disjoint gap annuli \((\tau Y_j,Y_j/2)\) at \(Y_j=X(4L_0)^{-1}D^{-j}\), \(0\le j\le2K\), cannot all contain one of the at most \(2K\) positive gaps between successive endpoints, including zero. Fix an empty annulus and its scale \(Y\). Cluster adjacent endpoints at gap at most \(\tau Y\), move each cluster to its least endpoint, add coefficients mod \(r\), and omit zero coefficients and the zero cluster. Endpoints are displaced by at most \(2K\tau Y\). The support changes by at most \(O(K^2\tau Y)\), so the largest surviving endpoint \(b\) is at least \(X/2\). Consecutive retained endpoints (including zero) are separated by at least \(Y/2\).

The first-floor sum changes on a set of real \(t\in[Y/2,Y]\) of measure \(O(K^2\tau Y)\). Indeed each phase \(e/t\) moves by \(O(K\tau)\); when \(e<Y/4\) there is no integer crossing, and for larger \(e\) the derivative and the number of crossings show that a neighborhood of width \(O(K\tau)\) around the integers has preimage measure \(O(K\tau Y)\), uniformly in \(e\). Sum over endpoints. This loss is at most \(\rho Y\) by our choice of \(C_1\). Also (3) follows since \(D\) is polynomial and \(L_0=\exp(O(K+\log(K+2)))\).

In reciprocal coordinate \(x=1/t\), the largest endpoint has jumps at \(j/b\) for integers \(j\in[L',2L']\), \(L'=b/Y\ge2L_0\). For any other retained endpoint \(a<b\), put \(\alpha=a/b\). A potentially interfering jump satisfies \(\|\alpha j\|\le\theta\). If no two such hits have index difference at most \(H_0\), there are at most \(L'/H_0+1\) hits. Otherwise subtract two hits and reduce the fraction to write \(\alpha=u/d+\xi\), \(1\le d\le H_0\), \((u,d)=1\), \(|\xi|\le2\theta/d\).

If \(|\xi|L'\le1/(4d)\), then every hit has index divisible by \(d\), since the other residues have distance at least \(1/(2d)>\theta\) from the integers. The case \(d=1\) is impossible: the approximating integer would be 0 or 1 and \(\min(a,b-a)/Y\ge1/2\). In the other case \(1/|\xi|<4dL'\); for each residue class mod \(d\), integer crossings of \(u j/d+\xi j\) number at most \(|\xi|L'+3\), each contributing at most \(2\theta/(d|\xi|)+1\) hits from that class. Summing gives at most \(28H_0\theta L'+3H_0\) hits. Thus each endpoint either has rare hits or interference confined to multiples of some \(d\ge2\).

Select one prime divisor of each such \(d\). Their number is at most \(2K\). Their product avoidance density is at least \(1/(2K+1)\): the \(i\)-th smallest distinct prime is at least \(i+1\), and the product of \(i/(i+1)\) telescopes. Inclusion–exclusion loses at most \(2^{2K}\) on the integer interval. Delete rare hits of the remaining endpoints and two boundary positions. The specified constants ensure at least \(L'/(4K+2)\) survivors: the sum of the rare-hit leading terms is less than \(L'/[100(K+1)]\), the other errors are absorbed by \(L_0\).

At each surviving \(j/b\) no other endpoint jumps within distance \(\theta/b\). The largest endpoint jumps by a nonzero coefficient modulo \(r\), so on one adjacent half of radius \(\theta/(2b)\) its sum is nonzero. The intervals are disjoint. On transforming back to \(t=1/x\) the measure is at least \(\theta Y/[16(2K+1)]>2\rho Y\). Subtract the earlier displacement loss to obtain measure \(\ge\rho Y\) for the original floor sum.

## 2. A uniform one-phase estimate over primes

Let \(W(P)=(\log P)^{3/5}/(\log\log P)^{1/5}\). Fix \(j=1,2\). For \(H_*\ge\log P\), provided \(H_*^2/(\log P)^3\le c_*\) for a sufficiently small absolute constant and \(V\ge C_*\log\log P\) for a sufficiently large absolute constant (where \(V\) is defined below), we have uniformly for real coefficients \(\log(2+|A|)\le H_*\) and subintervals \(I\subset[P,2P]\),
\[
 \sum_{q\in I,\ q\ \mathrm{prime}} e(A/q^j)
 =\int_I e(A/t^j)\frac{dt}{\log t}
   +O\big(P\exp[-c V]\big),\quad
 V=\min\{W(P),(\log P)^3/H_*^2\}.
 \tag{4}
\]
Here \(e(x)=e^{2\pi i x}\). This is a one-phase specialization of [Matomäki–Radziwiłł–Shao–Tao–Teräväinen, *Singmaster's conjecture in the interior of Pascal's triangle*, §4](https://arxiv.org/abs/2106.03335), retaining the savings in their Lemma 4.1, Proposition 4.2 proof, and Vaughan-identity argument. We provide the details as their stated uniform log-power error alone would not justify (1) or (2).

Let \(B_0=|A|/P^j\). If \(B_0\le \exp(c_0W(P))\) with \(c_0\) small, the classical Vinogradov–Korobov prime number theorem error (for instance the explicit estimates in [Johnston–Yang, *Some explicit estimates for the error term in the prime number theorem*](https://arxiv.org/abs/2204.01980)) and partial summation suffice; variation of the phase factor is \(O(B_0)\). Otherwise the integral is \(O(P/B_0)\) by monotone first derivative and partial summation. We need cancellation in the prime sum.

For a phase \(g(t)=A'/t^j\) on any subinterval of \([T,2T]\) with \(T\gg P^{1/3}\), normalized frequency \(B'=|A'|/T^j\), and \(\exp(c_1W(P))\le B'\le\exp(O(H_*+\log P))\), observe that
\[
 \frac{t^k}{k!}|g^{(k)}(t)|
 =\binom{k+j-1}{j-1}\frac{|A'|}{t^j}.
\]
Thus fixed comparison constant \(\alpha\) works in MRSTT (4.2) for every \(k\), since \(j=1,2\). The condition (4.3) holds because \(H_*^2/(\log P)^3\) is sufficiently small, with absolute constants accounting for \(T\gg P^{1/3}\). When \(B'\ge T^4\), Lemma 4.1 bounds the sum by \(T\exp(-c(\log P)^3/H_*^2)\). When \(B'<T^4\), the fifth-derivative estimate cited in the proof of Proposition 4.2 (bound \(\ll\alpha^{O(1)}(B'/T^5+1/B')^cT\log T\)) gives \(T\exp(-cW(P))\). Both savings are uniform.

Apply Vaughan's identity with both cutoff parameters \(P^{1/3}\) as in MRSTT §4, dividing into its shorter support intervals (only polylogarithmically many) and Type I, Type II sums, with the standard logarithmic weights. In Type I the inner variable is at least order \(P^{1/3}\) and its normalized frequency is comparable to \(B_0\); the preceding estimates and partial summation give \(P\exp(-cV)\) up to log powers. In Type II, Cauchy–Schwarz in the outer \(m\)-variable expands the inner variables \(u,u'\) at common scale \(N\). For fixed \(j\), the difference phase in \(m\) has normalized frequency comparable to \(B_0|u-u'|/N\). The pairs with \(|u-u'|\le N\exp(-c_0W(P)/2)\) are at most \(O(N^2\exp(-c_0W(P)/2)+N)\); both Type II scales are \(\gg P^{1/3}\), so they save the required factor trivially, including the diagonal. All other pairs have frequency \(\ge \exp(c_1W(P))\) and obey the same height bound. Apply the integer-sum estimate on the intersection of the support intervals, and take the Cauchy–Schwarz square root. The logarithmic weights and subdivisions are absorbed by selecting \(C_*\) in the hypothesis sufficiently large. Prime-power terms are \(O(P^{1/2}\log^{O(1)}P)\); partial summation replaces von Mangoldt weights by primes. This proves (4).

## 3. Transfer the floor measure to valuations

At the scale \(Y\) of (3), smooth the period-\(r\) factors \(e(hc_i\lfloor x\rfloor/r)\), \(0\le h<r\), with a compactly supported smooth mollifier of width \(\beta\ll\rho/(K+1)\), polynomially small in \(K+2\). Their modulus is at most 1 and they agree off the \(\beta\)-neighborhood of integer boundaries. Omit phases with \(e_i<Y/4\) (they have floor zero throughout). For all the other phases the real boundary-neighborhood measure is \(O(\beta Y)\), by the derivative argument above. The nonzero indicator is one minus the average over \(h\) of the products of these factors.

The smoothed Fourier coefficients have bound \(O_r(\min((1+|l|)^{-1},\beta^{-2}(1+|l|)^{-3}))\), by the bounded variation of the original factors and decay of the mollifier. Truncate at \(T=(K+2)^{O_r(1)}\) large enough that the uniform tail is \(\ll\rho/(K+1)\) with a small implied constant. The Fourier \(\ell^1\)-norm is \(O_r(\log(K+2))\) for each factor, and hence at most \(\exp(O_r(K\log\log(K+3)))\) for their product. Every Fourier mode combines to just one reciprocal phase of coefficient \(O_r(KTM)\). Choose \(H_*\) to bound this logarithmic height and \(\log Y\). Whenever (4) applies and \(K\log\log(K+3)\) is below a sufficiently small constant times its saving \(V\), the total error is \(o(\rho Y/\log Y)\). Boundary exceptional primes are bounded similarly via smooth majorants of integer neighborhoods, with one-factor Fourier norm \(O_r(\log(K+2))\). The real measure from §1 therefore supplies \(\gg\rho Y/\log Y\) primes in \([Y/2,Y]\) with nonzero first-floor sum.

If \(q^2\) divides any supported label in \((a,b]\), then \(b\ge Y^2/4\), and the distance of \(b/q^2\) to an integer is at most \(4S/Y^2\). Provided \(S/Y^2=o(\beta)\), all these primes lie in the \(\beta\)-boundary neighborhoods of second reciprocal phases. Their real measures are \(O(\beta Y)\), using the same derivative and crossing count with \(b/t^2\) in place of \(e/t\). Apply (4) with \(j=2\) and the smooth majorants, summing over \(O(K)\) intervals. Taking \(\beta\) sufficiently small compared with \(\rho/(K+1)\) removes at most a small fraction of the count. For surviving primes the first-floor sum is exactly the valuation modulo \(r\); there are no contributions from higher prime powers. In particular
\[
 \log D_r(\text{bank})\gg\rho Y
      \ge X\exp(-O_r(K\log(K+2))), \tag{5}
\]
and some surviving prime is \(\le Y\).

## 4. Applications

For Theorem 1 suppose \(S\ge\exp(L^{2/3+\varepsilon})\) and use \(X=S\). Under (1), \(K\log(K+2)=o(\log S)\). Hence \(\log Y\sim\log S\), and \(S/Y^2=S^{-1+o(1)}=o(\beta)\). The Fourier coefficient bound has logarithm \(O(\log M+\log(K+2))\) and satisfies (4)'s height condition because \(\varepsilon>0\) gives a fixed power gap below \((\log Y)^{3/2}\). Its saving is at least a constant times \(\min(L^{3\varepsilon},L^{2/5+3\varepsilon/5}/(\log L)^{1/5})\), while the Fourier loss is \(\exp(O_r(K\log\log(K+3)))\). Choosing the constant in (1) small suffices for §3. Equation (5) contradicts an \(r\)-th power.

For (3a), assume instead that \(\log S\) is larger than a sufficiently large constant times its proposed right side. Taking \(X=S\), (3) gives \(\log Y\ge \tfrac12\log S\), whence \(S/Y^2=o(\beta)\) with ample slack (by increasing that constant so \(\log Y\ge\tfrac34\log S\)). The assumption \(S\le M\) implies \(K\log(K+2)\ll L\), so the coefficient-height bound is \(H_*=O(L)\). The term \((L^2Z)^{1/3}\) ensures \((\log Y)^3/H_*^2\) is a sufficiently large constant times \(Z\), and the term \(Z^{5/3}(\log(Z+2))^{1/3}\) ensures \(W(Y)\) is also a sufficiently large constant times \(Z\), by monotonicity. In particular (4)'s hypotheses hold, its error saving dominates both Fourier norms and log powers, and (5) contradicts a rational \(r\)-th power. Small \(M\) or \(S\le1\) are absorbed into the constant. This proves (3a).

For Theorem 2 put \(L=\log n\). The hypothesis gives
\[
 n^{\gamma_0}\le \log D_r(\text{bank})
 \le(r-1)S\log M,
\]
so \(S\ge n^{\gamma_0-o(1)}\). First take \(X=S\). Under (2), \(K\log(K+2)=o(L)\), so \(Y\ge n^{\gamma_0-o(1)}\), and \(S/Y^2\le S^{-1}n^{o(1)}=o(\beta)\). The logarithmic coefficient height is \(O(L^{3/2-\delta})\) and satisfies (4)'s height condition because \(\delta>0\) gives a fixed power gap. Its savings are at least a constant times \(\min(L^{2\delta},W(n))\). Applying §3 and (5) shows \(S\le n^{1+o(1)}\) from \(\log D_r(Q)\le\log Q\). Now repeat with \(X=\min(S,n)\); \(Y\le n\), \(Y\ge n^{\min(\gamma_0,1)-o(1)}\). The same saving applies; if \(S\le n\) the cutoff is \(S/Y^2=S^{-1}n^{o(1)}\), otherwise it is \(n^{-1+o(1)}\); both are \(o(\beta)\), and there is a prime at most \(n\) with nonzero valuation mod \(r\). This contradicts roughness, completing the proof.


## 5. Consequence for rational correction factors

The proof gives a quantitative obstruction even if a bank matches the \(r\)-power class only after multiplication by a rational correction factor. In the hypotheses of Theorem 2 with \(0<\gamma_0\le1\), suppose
\[
 Q=A\,T\,U^r
\]
where \(A,U\) are positive rationals, and \(T\) is a bank of the allowed complexity and endpoint height. Here \(\operatorname{rad}(A)\) means the product of primes occurring in the numerator or denominator of \(A\) in lowest terms. Then
\[
 \log\operatorname{rad}(A)\ge n^{\gamma_0-o(1)}.
 \tag{8}
\]
More precisely, either \(\log\operatorname{rad}(A)\ge n^{\gamma_0}/(2(r-1))\) or \(A\) has \(n^{\gamma_0-o(1)}\) distinct prime factors at most \(n\) with exponents nonzero modulo \(r\).

Indeed multiplying by \(A\) changes any reduced valuation by at most \(r-1\), only at primes belonging to its radical, whence
\[
 |\log D_r(Q)-\log D_r(T)|\le(r-1)\log\operatorname{rad}(A).
\]
If the first alternative fails, \(D_r(T)\) has logarithmic size between \(n^{\gamma_0}/2\) and \(C_0 n\log n+n^{\gamma_0}/2\). Repeat the two-stage argument with that kernel in place of \(D_r(Q)\). It produces \(\gg\rho Y/\log Y=n^{\gamma_0-o(1)}\) distinct primes \(q\le n\) of nonzero bank valuation modulo \(r\). Since \(Q\) is \(n\)-rough and \(U^r\) has valuations divisible by \(r\), each such valuation must be canceled by \(A\), proving the second alternative and (8). This concerns exact multiplicative correction factors, not approximate additive relations or general square ownership.
