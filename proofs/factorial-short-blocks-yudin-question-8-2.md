# Short factorial blocks without a large-prime hypothesis

**Result.** This note answers Question 8.2 in Fedir Yudin, [*Square products of factorials and a conjecture of Erdős and Graham*](https://arxiv.org/abs/2610.01899), version 1, dated 1 October 2026, affirmatively, in the stronger pointwise form. In fact a bounded product or quotient of factorials that is a rational perfect power has a subpolynomial-length exponent support modulo that power. The proof is unconditional; it uses prime equidistribution from Matomäki–Radziwiłł–Shao–Tao–Teräväinen, not abc. This is a separate result arising from the shifted-factorial cofactor investigation, not the solution of Erdős #1102's fixed-shift squarefree-infinitude question.

**Verification.** The reciprocal-phase estimate, subsequence compactness, torus hyperplane argument, endpoint coalescence, and application to Yudin's precise hypothesis were independently audited by separate AI mathematical reasoning passes. The use of Proposition 1.13 in the published source and the statement of Question 8.2 in Yudin's paper were checked. This proof is not human peer reviewed or Lean-formalized; no priority claim is made.

## 1. Statements and consequences

For a positive real \(X\), a rational factorial ratio
\[
 T=\prod_{\nu=1}^K\left(\frac{b_\nu!}{a_\nu!}\right)^{s_\nu},
 \qquad 0\le a_\nu<b_\nu\le X^B,\quad s_\nu\in\mathbb Z
\]
has integer label profile \(w(j)=\sum_{\nu=1}^K s_\nu 1_{a_\nu<j\le b_\nu}\). We use \(0!=1\). Fix \(r\ge2\); the residue of the profile modulo \(r\) is what matters for prime valuations modulo \(r\).

**Theorem.** Fix \(K,B,\delta>0\) (with \(K\) a positive integer) and an integer \(r\ge2\). There exist constants \(\kappa,\gamma>0\) such that for all sufficiently large \(X\), if
\[
 \#\{j\ge1:w(j)\not\equiv0\bmod r\}\ge\delta X,
 \tag{1}
\]
then at least \(\gamma X/\log X\) primes \(p\in[\kappa X,X]\) satisfy \(v_p(T)\not\equiv0\bmod r\). Constants do not depend on the endpoints or integer exponents \(s_\nu\).

**Corollary 1 (subpolynomial support).** Fix \(K,r\) and \(\varepsilon>0\). If all endpoints are at most \(M\) and \(T\) is a rational \(r\)-th power, then for all sufficiently large \(M\)
\[
  \#\{j:w(j)\not\equiv0\bmod r\}< M^\varepsilon .
  \tag{2}
\]
Otherwise apply the theorem at \(X=M^\varepsilon\), \(B=1/\varepsilon\), \(\delta=1\), contradicting that every prime valuation is divisible by \(r\). In particular the total support is \(M^{o(1)}\) for fixed \(K,r\). For a product of distinct factorials, clusters separated by gaps at least \(M^\varepsilon\) must each have multiplicity divisible by \(r\), apart from a possible initial cluster within \(M^\varepsilon\) of zero. To see this, the exponent profile is constant between consecutive endpoint arguments; across any long gap its value must be zero mod \(r\) by (2).

**Corollary 2 (Yudin Question 8.2).** In Yudin's notation (4.1), suppose
\[
 (n)_{\ell_1}(m)_{\ell_2}c! \text{ is a square},\qquad
 n>n-\ell_1>m>m-\ell_2>c\ge0 ,
 \quad (x)_h=x!/(x-h)! .
\]
For every fixed \(\varepsilon>0\), all such representations at sufficiently large \(n\) have
\[
 \max(\ell_1,\ell_2)<n^\varepsilon .
\]
Indeed the three intervals \([n-\ell_1+1,n]\), \([m-\ell_2+1,m]\), and \([1,c]\) are disjoint, so the support of their combined profile modulo two is \(\ell_1+\ell_2+c\), which is at least \(\max(\ell_1,\ell_2)\). Apply (2) with \(M=n\), \(K=3,r=2\). Yudin's Lemma 5.1 proves this block-length conclusion under a hypothesis on the largest prime factor \(P(n)\); Question 8.2 asks whether it holds for almost all \(n\) without that hypothesis. Here no largest-prime assumption and no exceptional set are needed. This does not assert density limits for the sets \(D_k\) in Question 8.1.

**Corollary 3 (rough shifted-factorial cofactors).** Let \(c\in\{1,2,3\}\) be fixed, \(p^r\mid n!+c\), \(p>n\) prime, and \(Q=(n!/c+1)/p^r\). For sufficiently large \(n\), \(Q\) is an integer with no prime factor at most \(n\). Write \(D_r(Q)=\prod_q q^{v_q(Q)\bmod r}\) for its power-free kernel. More generally, any \(n\)-rough integer \(Q\) with \(\log D_r(Q)\ge a n\log n\) for fixed \(a>0\) cannot have the same \(r\)-free kernel as any bounded factorial ratio \(T\) with endpoints at most \(n^B\), for fixed \(B,K\). In fact \(D_r(T)\) must have small-prime log mass \(\gg n\) if its log size is that large. Proof: reducing \(w(j)\) modulo \(r\) to the range \([0,r-1]\), the integer \(D_r(T)\) divides the corresponding product of original labels. Thus
\[
 \log D_r(T)\le(r-1)B\log n\,\#\{j:w(j)\not\equiv0\bmod r\}.
\]
The given kernel-size lower bound implies (1) at \(X=n\), and the theorem supplies a prime at most \(n\) in \(D_r(T)\). For the actual normalized cofactor, the previously established [effective rational abc consequence](factorial-radical-deficit-checked-abc.md) or [simple-prime bound](factorial-simple-primes-cyclic-spectral.md) gives \(\log D_r(Q)\gg n\log n\) for fixed \(c\): removing an \(r\)-th power of a prime cannot remove any exact-valuation-one prime. This restricts representations of actual cofactors, not their existence.

## 2. The reciprocal-phase input

Use \(e(z)=\exp(2\pi i z)\). Proposition 1.13 of K. Matomäki, M. Radziwiłł, X. Shao, T. Tao and J. Teräväinen, [*Singmaster's conjecture in the interior of Pascal's triangle*](https://doi.org/10.1093/qmath/haac006), Q. J. Math. **73** (2022), 1137–1177, gives a prime-to-integral comparison for two reciprocal powers. Immediately after the proposition the authors explicitly state that the estimate extends to any fixed finite number of reciprocal phases. We need only fixed-degree, polynomial-height coefficients. Explicitly, for fixed \(J,D,A\), real \(|C_j|\le P^D\), and \(I\subseteq[P,2P]\),
\[
 \sum_{\substack{p\in I\\p\ {\rm prime}}}
 e\left(\sum_{j=1}^J C_j/p^j\right)
 =
 \int_I e\left(\sum_{j=1}^J C_j/t^j\right)\frac{dt}{\log t}
 + O_{J,D,A}(P(\log P)^{-A}).
 \tag{3}
\]
For clarity we describe the fixed-degree modification of their proof. In the proof of their integer-sum Proposition 4.2, set \(f(t)=\sum_{j\le J} C_j/t^j\) and \(F=\sum |C_j|/U^j\) on the scale \(U\). The normalized derivative
\[
 t^k f^{(k)}(t)/k!=(-1)^k
 \sum_{j\le J}\binom{k+j-1}{j-1}(C_j/U^j)(U/t)^j
\]
is a degree-at-most-\(J\) polynomial in \(U/t\) with coefficient norm comparable to \(F\) for each fixed derivative order \(k\). The required orders are bounded in terms of the fixed polynomial height exponent. Delete the sublevel sets where this derivative has absolute value less than \(F(\log U)^{-L}\). Each such set has measure \(O_J((\log U)^{-L/J})\) in the scaled interval and boundedly many components. This follows by taking \(J+1\) separated points of the sublevel set and using Lagrange interpolation; if its measure is \(h\), it bounds every polynomial coefficient by \(O_J(F(\log U)^{-L}h^{-J})\). Choosing \(L\) large gives the same logarithmic derivative bounds and negligible removed intervals as in their Proposition 4.2. Vinogradov's estimate (their Lemma 4.1) applies for \(F\ge U^4\) since \(F\) has polynomial height, and the smaller-\(F\) derivative estimate used in their proof applies for \((\log U)^C\le F<U^4\). Hence their integer-sum bound holds with this \(F\). For the prime estimate, Vaughan Type I scaling \(t=mn\) leaves \(F\) at the corresponding scale unchanged. In Type II differencing, the new coefficient at degree \(j\) is \(C_j(n^{-j}-(n')^{-j})\), so the new \(F\) is comparable, with fixed-degree constants, to \(F|n-n'|/n\) on comparable dyadic scales. The diagonal and small differences are handled as in the proof of Proposition 1.13, with the same bounds after adjusting logarithmic powers. The small-\(F\) prime estimate follows by partial summation and the prime number theorem. The large-\(F\) integral is negligible by removing the analogous derivative sublevel of the polynomial phase in \(P/t\) and integration by parts. This gives (3) for fixed \(J,D,A\) by their argument. In particular, the application below does not require a growing number of reciprocal powers or heights beyond polynomial.

Fourier approximation of any fixed continuous periodic function of finitely many such phases now compares its prime sum to its log-weighted integral, with error \(o(X/\log X)\) on each interval \([X/C,X]\) for any fixed \(C>1\). Divide phases by \(r\) if their period is \(r\), and combine coefficients of the same reciprocal power for each Fourier mode. Continuous functions can be uniformly approximated by finite trigonometric polynomials; applying (3) to their finitely many modes and a finite dyadic subdivision proves the comparison. This is the only prime-equidistribution input.

## 3. Reduction to continuous phases

Let \(J=\lceil B\rceil+1\). For fixed \(C\) and sufficiently large \(X\), \(p^{J+1}>X^B\) whenever \(p\ge X/C\), so Legendre's formula gives the valuation as a sum over degrees \(1,\ldots,J\).

Express the profile in terms of its endpoint jumps. After combining coincident endpoints and taking coefficients modulo \(r\), write
\[
 v_p(T)\equiv
 \sum_{i=1}^{h} c_i\sum_{j=1}^J\left\lfloor e_i/p^j\right\rfloor\bmod r,
 \tag{4}
\]
where \(h\le2K\), \(e_i\in[0,X^B]\) are distinct endpoint indices, and \(c_i\not\equiv0\bmod r\). The notation \(e_i\) here means an integer endpoint, not the exponential function. Endpoint zero may be omitted. Set \(y=X/p\) and \(\lambda_{i,j}=e_i/X^j\), so the continuous expression is the sum of \(c_i\lfloor\lambda_{i,j}y^j\rfloor\). Let \(g_r(x)=\exp(2\pi i\lfloor x\rfloor/r)\), which is \(r\)-periodic. The product of \(g_r\) of the phases, raised to the corresponding \(c_i\), equals 1 exactly when (4) vanishes.

Smoothing this discontinuous test causes negligible error in the following sense. Work along any subsequence and take a further subsequence so that each of the finitely many \(\lambda_{i,j}\) tends to zero, to a finite positive value, or to infinity. For any fixed \(C\), phases tending to zero are uniformly between 0 and 1 and have floor zero eventually. For the other coordinates, the set on \(1\le y\le C\) lying within distance \(\xi\) of an integer under \(y\mapsto\lambda_{i,j}y^j\) has measure \(O_{C,J}(\xi)+o(1)\) along the subsequence: for an unbounded frequency count crossings and divide by the derivative \(\gg\lambda_{i,j}\), and for finite positive frequency use its limiting finitely many crossings. Smooth majorants of these boundary neighborhoods and (3) give corresponding prime counts \(O(\xi X/\log X)+o(X/\log X)\). Replacing the floor-residue test by a bounded continuous periodic function away from these neighborhoods, and then letting \(\xi\downarrow0\), proves the prime-to-continuous comparison along the subsequence. In particular, if there are \(o(X/\log X)\) primes in \([X/C,X]\) with nonzero valuation modulo \(r\), then the set of \(y\in[1,C]\) for which the continuous expression is nonzero modulo \(r\) has measure \(o(1)\), since
\[
  \frac{dp}{\log p}\quad\longleftrightarrow\quad
  \frac{X}{\log X}(1+o_C(1))\,\frac{dy}{y^2}.
\]

Suppose the theorem fails. A diagonal choice then gives a sequence \(X\to\infty\) with (1) but with \(o(X/\log X)\) nonzero-valuation primes in \([X/C,X]\) for **every fixed** \(C>1\): at stage \(k\) take \(\kappa=1/k,\gamma=1/k\) and \(X\) tending to infinity. Along this sequence the continuous expression must vanish modulo \(r\) outside a set of measure \(o(1)\) on every such interval.

## 4. Collapse endpoints that coalesce on the scale \(X\)

Pass to a further subsequence so that the number of endpoints and their coefficients modulo \(r\) are fixed, and every adjacent scaled gap \(e_{i+1}/X-e_i/X\) either tends to zero or has a positive lower bound. Combine every cluster with gaps tending to zero to one endpoint, summing its coefficients modulo \(r\); delete zero total coefficients. This changes the support of the original label profile by only \(o(X)\), since there are a bounded number of endpoints and each is moved by \(o(X)\). Thus the retained support is at least \(\delta X/2\) for large \(X\), and the largest retained endpoint is at least \(\delta X/2\).

For every fixed \(C\) and \(j\) each moved phase differs uniformly by \(o(1)\); the same boundary estimate from §3 shows that these moves change the continuous residue only on a set of measure \(o(1)\). The retained expression therefore still vanishes asymptotically almost everywhere on \([1,C]\). Retained distinct first-power frequencies \(\lambda_{i,1}\) are separated by a fixed positive constant on the chosen subsequence. Those tending to zero have floor zero on every fixed \([1,C]\), and may be omitted. There is at least one retained frequency with positive lower bound, by the support condition.

## 5. A compact limit of the oscillating phases

We spell out the needed finite-dimensional compactness argument. Along a further diagonal subsequence, for every \(j\) and integer vector \(k\in\mathbb Z^h\) the number \(k\cdot\lambda_j\) either converges to a finite real limit or diverges in absolute value. Here \(\lambda_j=(\lambda_{1,j},\ldots,\lambda_{h,j})\). Let \(L_j\) be the subgroup of \(k\) having finite limit. It is saturated: if a nonzero integer multiple of \(k\) is in \(L_j\), so is \(k\). Choose \(v_j\in\mathbb R^h\) representing the limiting linear functional on \(L_j\), so \(k\cdot v_j=\lim k\cdot\lambda_j\) on \(L_j\). Let \(G_j\) be the annihilator of \(L_j\) in the torus \((\mathbb R/r\mathbb Z)^h\), a connected torus since \(L_j\) is saturated.

On every fixed interval \(y\in[1,C]\), the joint continuous distribution of \(y\) and the phases \(\lambda_{i,j}y^j\bmod r\) converges to the following limit: \(y\) is uniform, and conditional on \(y\) the phase vectors for different degrees are independent, with vector at degree \(j\) Haar-uniform on \(G_j+v_jy^j\). To verify this, test a Fourier mode with integer vectors \(k_j\) and a continuous weight in \(y\). If every \(k_j\in L_j\), the polynomial phase converges uniformly and gives the asserted limit. Otherwise at least one coefficient \(k_j\cdot\lambda_j\) diverges. Normalize the polynomial by the maximum absolute coefficient, pass along subsubsequences if needed to a nonconstant limiting polynomial (there is no constant term), remove arbitrarily small neighborhoods of its derivative zeros, and integrate by parts on the complement. The oscillatory integral tends to zero; continuous weights follow by approximation. This is exactly the Haar prediction of zero for a nontrivial character on one of the independent subtori. Density of finite Fourier sums gives joint weak convergence.

The discontinuity set of the floor test has limit measure zero: a nonconstant coordinate on \(G_j\) is Haar-uniform modulo \(r\), while a constant coordinate has a bounded frequency, and after omitting those tending to zero its positive limiting polynomial meets integer boundaries only at finitely many points of each compact \(y\)-interval. Thus the residue test converges in expectation (or use the smoothing argument of §3). In view of the contradiction sequence, the product of the degree-residue factors is 1 for almost every \(y\ge1\) and almost every point of the independent Haar subtori. In particular, for almost every \(y\), the degree-one product must be constant on \(G_1\) almost everywhere.

## 6. The unmatched hyperplane

Suppose some retained first-power frequency diverges. Then \(G_1\) has a nonconstant coordinate. Parameterize this connected torus by a torus of dimension \(d\) with coordinates \(z\in(\mathbb R/r\mathbb Z)^d\). Each original coordinate on the torus has form
\[
 \ell_i\cdot z + v_{i,1} y,\qquad \ell_i\in\mathbb Z^d .
\]
The degree-one floor test jumps along hyperplanes where this expression is an integer, with a nonzero coefficient \(c_i\) modulo \(r\).

Fix a primitive integer direction \(\ell\) for which a nonconstant coordinate is of the form \(\ell_i=k_i\ell\), \(k_i\ne0\). For generic fixed \(y\), hyperplanes of two coordinates on this line can coincide only if their normalized drifts \(v_{i,1}/k_i\) agree: if they differ, coincidence requires a nonzero multiple of \(y\) to equal one of finitely many constants modulo \(r\), a measure-zero set. Group the coordinates with the same direction and normalized drift \(\theta\). In any nonempty group the largest \(|k_i|\) occurs uniquely. Otherwise equal absolute multipliers with the same normalized drift would imply either \(\ell_i=\ell_{i'}\) and \(v_{i,1}=v_{i',1}\), or \(\ell_i=-\ell_{i'}\) and \(v_{i,1}=-v_{i',1}\). By the annihilator definition these yield \(\lambda_{i,1}-\lambda_{i',1}\to0\) or \(\lambda_{i,1}+\lambda_{i',1}\to0\), respectively. The first contradicts separated retained endpoints; the second contradicts nonnegative unbounded frequencies.

For the unique largest multiplier \(k_i\), the hyperplane
\[
 \ell\cdot z+\theta y=1/|k_i|\pmod r
\]
is a jump for that coordinate and not for any smaller absolute multiplier in its group. It is not a jump of another normalized-drift group at generic \(y\). Hyperplanes from nonproportional characters can meet it only in lower-dimensional sets; choose a point away from their intersections. Crossing this hyperplane changes the mod-\(r\) floor sum by \(\pm c_i\ne0\). The test cannot be constant almost everywhere on \(G_1\), contradicting §5.

If instead all first-power frequencies converge boundedly, their retained positive limits are distinct. The higher-power frequencies tend to zero. The limiting test is then the deterministic function \(\sum_i c_i\lfloor v_{i,1} y\rfloor\bmod r\). At \(y=1/v_{\max}\) the coordinate with largest positive frequency has a jump and every smaller positive frequency has none; some adjacent open interval has nonzero test. This also gives a nonzero interval in \(y\ge1\): simultaneous recurrence on the finite torus of frequencies produces arbitrarily large positive integer translates \(\tau\) with all \(v_{i,1}\tau\) tending to zero modulo \(r\). Translate a compact subinterval away from the jumps; its residue remains nonzero for such a sufficiently accurate recurrence. This contradicts the test vanishing almost everywhere for \(y\ge1\).

Both cases contradict the assumed failure of the theorem. This proves the uniform conclusion and all three corollaries.


## 7. Stronger support-scale theorem: subexponential bound with exponent \(2/3\)

We give an alternative argument for the first theorem at the support's own scale, using only the **one-phase cases of the published** Matomäki–Radziwiłł–Shao–Tao–Teräväinen Proposition 1.13, rather than any extension to a growing number of reciprocal phases. This argument and its rough-cofactor consequence were independently audited.

Reduce the profile \(w(j)\) modulo \(r\). It is supported on a union of at most \(2K\) disjoint intervals of constant nonzero residue modulo \(r\); write \(H\) for the total number of labels in this support and \(M\) for the largest original endpoint. Intervals on which the profile is zero modulo \(r\) have no effect on prime valuations modulo \(r\), even at higher powers.

**Support-scale theorem.** For fixed \(K,r,\epsilon>0\), if \(T\) is a rational \(r\)-th power, then for sufficiently large largest endpoint \(M\),
\[
 H<\exp((\log M)^{2/3+\epsilon}).
 \tag{10}
\]
In particular, the short-block conclusions above hold with a subexponential bound \(\exp((\log M)^{2/3+o(1)})\) in place of \(M^{o(1)}\). For a product of \(K\) distinct factorials that is a perfect \(r\)-th power, group the ordered arguments in batches of \(r\) starting from the largest. All gaps inside each batch contribute to the nonzero profile modulo \(r\), so each batch has span at most \(H\). If fewer than \(r\) smallest arguments remain, their largest argument is at most \(H\). This supplies an explicit cluster structure for fixed \(K,r\).

Here is the proof. More generally, work at any scale \(X\to\infty\) with \(H\ge\eta X\) for fixed \(\eta>0\), \(H=o(X^2)\), and
\[
 M\le\exp((\log X)^{3/2-\delta})
 \tag{11}
\]
for fixed \(\delta>0\). The **first-power-only** compactness argument in §§3–6, applied at scale \(X\) to \(\sum_i c_i\lfloor e_i/p\rfloor\bmod r\), gives \(\gg_{K,r,\eta} X/\log X\) primes \(p\in[\kappa X,X]\) where this sum is nonzero. Indeed the proof of the limiting tori and unmatched jumps applies without any change to first-power phases. To sample them at primes, Fourier frequencies all give phases \(A/p\) with \(|A|=O_{K,r,\xi}(M)\) for fixed smoothing width \(\xi\). These are covered by the stated, published one-phase Proposition 1.13 under (11) (use a slightly smaller \(\delta\) to absorb the fixed factors). The endpoint collapse and boundary-neighborhood estimates work for all frequencies, bounded or unbounded, exactly as in §§3–4. No higher-power phases are needed at this stage.

We now discard primes \(p\in[\kappa X,X]\) such that **any** surviving support label is divisible by \(p^2\). For a support interval \((a,b]\) of length at most \(H\), an occurrence of a multiple of \(p^2\) implies \(b\ge p^2\) and
\[
 0\le \{b/p^2\} < H/p^2=o(1).
\]
If \(b<\kappa^2X^2\) no hit is possible. For other \(b\), the monotone continuous phase \(b/t^2\) on \([\kappa X,X]\) has variation comparable to \(b/X^2\), which is bounded below by \(\kappa^2\). The set of \(t\) on which its fractional part is within a fixed width \(\xi\) of an integer has measure \(O_\kappa(\xi X)\): count the \(O_\kappa(b/X^2+1)\) crossings and divide by the minimum derivative of order \(b/X^3\). Smoothly majorize that fractional-part neighborhood and apply the published reciprocal-square prime estimate \(A/p^2\) of Proposition 1.13, with fixed \(\xi\) and (11). The prime count is \(O_\kappa(\xi X/\log X)+o(X/\log X)\). Let \(\xi\downarrow0\) after \(X\to\infty\); each of the bounded number of support intervals therefore has \(o(X/\log X)\) square-hit primes. On the remaining primes every support label has valuation either zero or one, so the first-power valuation modulo \(r\) is the entire valuation modulo \(r\). We have proved that \(\gg X/\log X\) primes in \([\kappa X,X]\) genuinely have \(v_p(T)\not\equiv0\bmod r\) in the more general range (11), \(H\ge\eta X\), \(H=o(X^2)\).

If (10) were false along infinitely many \(M\), take \(X=H\). The assumed lower bound on \(H\) implies (11) for some fixed \(\delta>0\), since \((2/3+\epsilon)(3/2-\delta)>1\) upon choosing \(\delta\) small (the conclusion is trivial if the hypothesized \(H\) already exceeds \(M\)). Now \(H=o(X^2)\) automatically. The nonzero valuations obtained contradict that \(T\) is an \(r\)-th power.

### Stronger exclusion for actual rough cofactors

The factorial-ratio kernel exclusion of Corollary 3 also improves: with \(K,r\) fixed, **superpolynomial endpoints**
\[
 M\le\exp((\log n)^{3/2-\delta})
 \tag{12}
\]
are allowed, for any fixed \(0<\delta<1/2\). Explicitly, let \(Q\) be an \(n\)-rough positive integer with \(\log D_r(Q)\ge a n\log n\) and \(Q\le n!+3\). It cannot have \(D_r(Q)=D_r(T)\) for any such bounded bank of factorial intervals.

If the kernels coincide, their common log mass is at most \(O(n\log n)\). Since \(\log D_r(T)\le(r-1)H\log M\), (12) implies \(H\gg n/(\log n)^{1/2}\). If \(H>n\), first take the above argument at scale \(X=H\). The endpoint bound (11) holds, and \(H=o(H^2)\), so it gives \(\gg H/\log H\) primes of nonzero valuation modulo \(r\), hence \(\log D_r(T)\gg H\). Thus \(H\ll n\log n\) in this case as well. In both cases set \(X=\min(H,n)\). Then \(\log X\sim\log n\), \(H\ge X\) and \(H=O(n\log n)=o(X^2)\). Bound (11) holds at this scale with, for example, \(\delta/2\). The support-scale argument gives a nonzero kernel prime \(p\le X\le n\), contradicting \(n\)-roughness. This applies to the actual normalized shifted-factorial cofactor in Corollary 3 using the same earlier kernel-mass bound. It still does not force an arbitrary cofactor to have a factorial-bank representation.
