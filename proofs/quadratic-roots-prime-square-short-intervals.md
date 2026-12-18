# Near-optimal bounds for short intervals of quadratic roots modulo prime squares

*AI-assisted proof note. The estimate is unconditional. It concerns prime moduli squared, not ordinary prime moduli, and does not assert equidistribution on fixed-length intervals.*

**Theorem.** Fix an integer \(D\ne0\) for which \(-D\) is not a square, and \(\epsilon>0\). For \(Y\ge3\), uniformly over intervals \(I\subset[0,1]\) of length at most \(Y^{-\epsilon}\), at most
\[
 O_{D,\epsilon}\bigl(Y\log\log(3Y)/(\log Y)^2\bigr)
\]
primes \(Y<p\le2Y\) admit an integer \(0\le x<p^2\) such that \(x/p^2\in I\) and \(p^2\mid x^2+D\). Taking intervals at the two endpoints shows the same bound for primes admitting \(0<|x|\le p^{2-\epsilon}\). In particular the least positive root, when it exists, is \(p^{2-o(1)}\) on a relative-density-one set of primes, in the sense that each fixed power loss has a density-zero exceptional set. The exponent \(2\) is maximal, since a residue representative is always less than \(p^2\).

**Other quadratic polynomials.** The same interval bound holds for the normalized roots of any fixed irreducible integral quadratic \(g(T)=AT^2+BT+C\) modulo \(p^2\). Apply the theorem to \(x=2AT+B\) and \(D=4AC-B^2\). On a small interval for \(T/p^2\), the image modulo one is a circular interval at most a fixed constant times as long; shrink the exponent slightly to absorb the constant. The finitely many primes dividing \(2A\) do not matter.

**Dyadic consequence.** For every fixed nonzero integer \(c\) and every \(\epsilon>0\), there is a relative-density-one set of primes \(p\) on which \(p^2\mid 2^n+c\) implies \(p\ll_{c,\epsilon}2^{(1/4+\epsilon)n}\), except at the finitely many rows where \(2^n+c=0\). This does not bound the exceptional primes prime-by-prime and does not give squarefree infinitude for a fixed shift.

For context, [Duke, Friedlander and Iwaniec](https://annals.math.princeton.edu/1995/141-2/p08) prove equidistribution for prime moduli. Kitaoka's Conjecture 1.2 in *A Statistical Relation of Roots of a Polynomial in Different Local Fields II* concerns the stronger distribution of successive lift digits. The short-window bound below is not that stronger statement. The use of a rotated quadratic norm is related to the earlier [dyadic angle note](dyadic-quadratic-field-prime-power-angles.md).

## 1. A rotated lattice for the prime ideals

Write \(H=\sqrt Y\). A relevant large prime \(p\) splits in \(\mathbb Q(\sqrt{-D})\). There are fixed positive integers \(C_0\), in a finite set depending only on \(D\), such that
\[
 A_0^2+D B_0^2=C_0p,\qquad |A_0|,|B_0|\ll_D H.
\]
Indeed for each ideal class take a fixed integral ideal in the inverse class, clear the fixed denominator of a generator of its product with the prime ideal, and take norms. In the real case use narrow classes and a totally positive generator; multiplying by powers of a fixed totally positive unit makes its two real embeddings comparable to \(H\). The imaginary case needs no unit adjustment.

Fix \(0<\eta<1\), set \(Q=H^\eta\) and \(W=H/Q\). Dirichlet approximation to \(B_0/A_0\) when \(|A_0|\ge |B_0|\), or to \(A_0/B_0\) otherwise, gives relatively prime \(u,v\) of height \(h=\max(|u|,|v|)\ll Q\) with
\[
 a=u A_0+Dv B_0,\qquad b=u B_0-v A_0,\qquad |b|\ll W .
\]
For \(D<0\) use only the first chart: the positive norm and coordinate bounds give \(|B_0/A_0|\le 1/\sqrt{-D}-c_D\). Consequently \(C=u^2+Dv^2\asymp_D h^2>0\) in both signs. Replacing \((u,v)\) by its negative as needed, \(a\asymp_D Hh\), since \(a^2+Db^2=CC_0p\). The case \(v=0\) has \(u=\pm1\) and \(C=1\).

Because \(v a+u b=C B_0\) and \(v\) is a unit modulo \(C\), write \(a=\lambda b+Ct\) with \(\lambda^2+D\equiv0\bmod C\) and \(|\lambda|\le C/2\). Modulus \(1\) imposes no restriction. For each \((u,v)\) we have \(|t|\ll T=H/h\) and \(|b|\ll W\); \(T\gg W\). There are \(O(h)\) directions of height \(h\), so the summed box area is \(O(H^2)\). In particular directions need not be disjoint and no distribution of primes in angular sectors is used. The pairs with \(|b|<W/(\log H)^4\) contribute \(O(H^2/(\log H)^4+HQ)\), by summing the shorter boxes over all directions. Discard them.

If \(d\mid \gcd(b,C)\), then \(v A_0\equiv u B_0\bmod d\). Thus \(d\mid A_0^2+D B_0^2\); since \(C\ll Q^2=o(p)\), it follows that \(\gcd(b,C)\mid C_0\). Also \(\gcd(a,b)\mid C_0\): a prime dividing both has its square dividing \(CC_0p\); at such a prime the preceding gcd bound gives the claim on valuations (if its valuation in \(b\) exceeds that in \(C_0\), its valuation in \(C\) cannot exceed that in \(C_0\)). Here \(p\nmid ab\), because \(0<a<p\) and \(0<|b|<p\) for large \(H\).

## 2. Removing boxes with unsuitable \(b\)

Fix \(\kappa>0\) very small compared with \(1-\eta\). Put \(E=(\log H)^B\), where \(B\) is a sufficiently large fixed constant chosen below. Outside \(O(H^2\log\log H/(\log H)^2)\) pairs representing primes, \(b\) has a prime factor \(r\in[E,H^\kappa]\). To show this use the upper-bound combinatorial sieve on each \(t,b\) box, with sifting limit \(H^\kappa\) and level a small fixed power of \(W\). Avoid the zero locus of
\[
 F(t,b)=Ct^2+2\lambda tb+((\lambda^2+D)/C)b^2=C_0p
\]
at every sieving prime \(\ell\nmid 2DC_0\), and also \(b=0\bmod\ell\) in the range \([E,H^\kappa]\). For \(\ell\nmid 2DC_0\), the number of zero lines of \(F\), not counting the origin separately, is \(1+(\frac{-D}{\ell})\). When \(\ell\mid C\) the two lines are distinct, since \(2\lambda\) is a unit there and \(-D\) is a square; in this case they include \(b=0\). Otherwise adding \(b=0\) in the extra range increases the number of forbidden lines by one. Therefore the sieve product is
\[
 \ll_D (\log H^\kappa)^{-1}
       \prod_{E\le\ell\le H^\kappa,\ \ell\nmid 2DC_0C}(1-1/\ell)
 \ll_{D,\kappa,B} \frac{\log\log H}{(\log H)^2}.
\]
The first factor uses the fixed quadratic character and the reciprocal-prime Mertens estimate; the omissions from \(C\) cost a bounded factor, since \(\sum_{\ell\mid C,\ell\ge E}1/\ell\ll\log H/(E\log E)\). Local origin and line-overlap terms are \(O(\ell^{-2})\) uniformly. For squarefree \(d\) up to \(W^{1/4}\), the box count remainder is
\(O(4^{\omega(d)}(T+W+d))\), by counting the forbidden residue pairs, at most \(4^{\omega(d)}d\), individually. Its total with the sieve weights is \(o(TW/(\log H)^A)\) for any fixed \(A\). This justifies the uniform sieve bound; the upper half of the fundamental lemma in bounded dimension suffices, for instance [Iwaniec, *Rosser’s sieve*, Theorem 4](https://www.impan.pl/shop/publication/transaction/download/product/102606?download.pdf=). Summing over directions proves the claimed deletion bound.

Fix a small absolute \(\sigma>0\), say \(1/100\). Also discard \(b\) with its squarefull part exceeding \(E^\sigma\), or with \(K^{\omega(b)}>E^\sigma\), for a large fixed \(K\) chosen after a differencing order below. These deletions cost \(O(H^2/(\log H)^4)\) if \(B\) is large enough. The first assertion follows by counting square divisors \(d^2\mid b\) with \(d\ge E^{\sigma/3}\). For the second use the elementary mean estimate \(\sum_{1\le b\le cW}K^{\omega(b)}\ll_K W(\log H)^{K}\), obtained by expanding \(K^{\omega(b)}=\sum_{d\mid b,\ d\ \mathrm{squarefree}}(K-1)^{\omega(d)}\). In particular a chosen medium \(r\) divides \(b\) exactly once.

## 3. The small-root phase

Let \(C_1=CC_0\). If \(p^2\mid x^2+D\), choose the sign such that \(\pm b x\equiv a\bmod p\), and set
\[
 L=C_1p+2a(\pm bx-a)=p^2J .
\]
The divisibility follows by expanding \(b^2(x^2+D)\) around \(\pm bx=a\). Also \(L\ne0\): otherwise \(a\mid Db^2\), impossible since \(\gcd(a,b)\mid C_0\) and \(a\) tends to infinity. Reducing \(L\) modulo \(a\) and \(b\) gives \(p^2J\equiv C_1p\bmod a\) and \(p^2J\equiv-C_1p\bmod b\). Cancel \(p\), which is a unit in both moduli, multiply by \(C_1\), and use \(C_1p=a^2+Db^2\) to obtain
\[
 Db^2J\equiv C_1^2\bmod a,\qquad a^2J\equiv-C_1^2\bmod b .
\]
Let \(b_*\) be \(|b|\) with all primes dividing \(2DC_0\) removed, \(M=b_*^2r\) and \(U=C_1^2\). Then \(\gcd(a,M)=1\) and \(\gcd(C,M)=1\). The integer \(k=(Db^2J-U)/a\) satisfies
\[
 k\equiv -U\bar a-Db^2U\bar a^3\bmod M .
\]
Here \(Db^2J\bmod M\) depends only on \(J\bmod r\), so the second congruence for \(J\) proves the identity. Bars denote modular inversion. Thus the phase defined solely by the rotated coordinates,
\[
 z(t)=\frac{-U\bar a-Db^2U\bar a^3}{M}+\frac{U}{aM}\pmod 1 ,
\]
satisfies \(z(t)\equiv Db^2J/(aM)\pmod1\) at every root, regardless of the sign.

We prove that any circular interval of length at most \(2(\log H)^{-4}\) contains \(z(t)\) for at most \(O(T/(\log H)^3)\) choices of \(t\) per admissible \(b\) and direction. It is enough to use frequencies \(1\le k_0\le(\log H)^5\). Write \(b_*=r s v_2\), where \(s\) contains the primes dividing \(b_*/r\) exactly once and \(v_2\) is squarefull. Thus \(M=M_0s^2\), \(M_0=r^3v_2^2\), \((M_0,s)=1\), \(v_2\le E^\sigma\), and \(s\ll W/r\), \(s\gg H^{1-\eta-\kappa}/(\log H)^{O(1)}\).

Apply the van der Corput inequality \(j\) times to the sum of \(e(k_0 z(t))\), with shifts \(M_0 h_i\), \(1\le h_i\le R=\lfloor E^\rho\rfloor\), where \(\rho>0\) is sufficiently small depending on \(j\). With zero extension at the original interval and at nonunits, the normalized \(2^j\)-th power is bounded, up to a constant depending on \(j\), by \(R^{-1}\) plus the average of the normalized absolute \(j\)-fold correlation sums. This is the usual Cauchy–Schwarz iteration of the one-step inequality; the translates have total length \(O(T)\) because \(jM_0R=o(T)\).

Modulo \(M_0\) the rational phase cancels; modulo \(s^2\) all cubic terms vanish, leaving a signed sum of inverses at the \(2^j\) shifts. For the real phase \(G(t)=k_0U/(M a(t))\), its amplitude on \(a\asymp Hh\) is at most
\[
 O(H^{5\eta-3}(\log H)^{O(1)}).
\]
Indeed \(U\ll h^4\), \(a\asymp Hh\), and \(M\gg W^2/(\log H)^{O(1)}\). Differentiating \(G\) costs \(O(1/T)\) per derivative. Its \(j\)-fold finite difference has total variation \(O_j(H^{5\eta-3}(\log H)^{O(1)}(M_0R/T)^j)=O(1)\) on the joint interval of support. Choose \(\kappa\) small, then \(j\) large in terms of \(1-\eta\), so \(5\eta-3-j(1-\eta-3\kappa)<0\). Partial summation therefore reduces the real-weighted sum to the unweighted incomplete modular sums without power loss.

Discard the \(O_j(R^{j-1})\) tuples of shifts whose subset sums coincide as integers; each coincidence imposes one nontrivial linear equation. For the remaining tuples let \(\Delta\) be the product of the nonzero differences of their subset sums. A completed sum, including an arbitrary additive frequency for completion, has modulus \(s^2\). At each prime \(\ell\mid s\) with \(\ell\nmid k_0\Delta\), the \(2^j\) poles are distinct; the derivative of the signed inverse combination plus the additive linear term is not identically zero and has at most \(2^{j+1}\) roots off the poles. Writing a residue modulo \(\ell^2\) as \(x+\ell y\), summing \(y\) forces precisely that derivative condition. The local sum is thus \(O_j(\ell)\). At a bad prime use \(\ell^2\). The total complete bound is
\[
 O_j\bigl(K_j^{\omega(s)}s\,\gcd(s,k_0\Delta)\bigr).
\]
The unit restrictions from \(M_0\) can be imposed by inclusion–exclusion over its prime divisors: every shift is a multiple of \(M_0\), so each such prime excludes just one class, and the steps in the resulting progressions are coprime to \(s\). Usual interval completion (with full periods included if necessary) consequently gives a normalized bound
\[
 \ll_j (2K_j)^{\omega(|b|)}\,|k_0\Delta|\,
    (1/s+s/T)\log(2M).
\]
Since \(|\Delta|\le (jR)^{4^j}\), choose \(\rho\,4^j<1/20\) and \(K\ge2K_j\). The bound is at most \(E^{-1/2}\) for large \(B,H\): use \(s/T\ll1/r\le1/E\), \(s^{-1}\) power-small, and absorb the logarithms. The excluded tuples cost \(O_j(R^{-1})\). Van der Corput now gives \(|S|/T\ll_j E^{-\nu}\) with \(\nu>0\) fixed in terms of \(j,\rho\). Taking \(B\) sufficiently large, the Erdős–Turán discrepancy bound gives the claimed \(O(T/(\log H)^3)\) count near zero (restrict to the actual units; their total is at most \(O(T)\)). This concludes the phase bound.

## 4. Finishing

At a root the formula for \(L\) gives, with the same choice of sign,
\[
 z(t)\equiv \pm\frac{2D b^3}{M}\frac{x}{p^2}
   +\frac{Db^2(Db^2-a^2)}{a M p^2}\pmod1.
\]
The remainder is \(O(H^{\eta-3}(\log H)^{O(1)})\), uniformly, using \(b^2/M\ll E^{2\sigma}\), \(a\ll H^{1+\eta}\), and \(b\ll a\). For fixed \(b\) the image of the specified interval under each sign is an interval of length \(O(W E^{2\sigma}Y^{-\epsilon})\); its center does not depend on \(t\). Choose \(\eta>1-2\epsilon\), \(0<\eta<1\). Each image and its enlargement by the remainder then fit in a circular interval of length \(2(\log H)^{-4}\). The discrepancy bound in Section 3 deletes \(O(T/(\log H)^3)\) pairs per \(b\) and direction, or \(O(H^2/(\log H)^3)\) in total. The leading exceptional count is the upper-bound sieve deletion in Section 2. This proves the theorem.

For the dyadic consequence use \(x=2^{\lceil n/2\rceil}\) and \(D=c\) or \(2c\) according to parity. When \(-D\) is a square, \(p^2\) divides one of the two linear factors \(x\pm\sqrt{-D}\) for all unramified primes, so the same asserted bound actually holds for every sufficiently large \(p\) in that parity, apart from zero values. Finite intersections of the prime sets retain relative density one. No estimate on the exponent-row coverage of the exceptional primes is used.


## 5. A uniform subpower window

The sifting and differencing parameters can also depend slowly on \(Y\). Uniformly for every interval \(I\) of length at most
\[
   \exp\!\left(-2100\,\frac{\log Y}{\log\log Y}\right),
\]
the prime count in the theorem is
\[
   O_D\!\left(\frac{Y(\log\log Y)^2}{(\log Y)^{19/10}}\right).
\]
In particular, outside a set of primes with convergent reciprocal sum, any nonzero root satisfies
\[
             |x|\ \geq\ p^2\exp\!\left(-2200\,\frac{\log p}{\log\log p}\right)
\]
for all sufficiently large \(p\). Passing from \(Y\) to \(p\in(Y,2Y]\) only changes the constant, and using dyadic \(Y\) gives the reciprocal summability. The corresponding dyadic-shift cutoff is \(p\le 2^{n/4}\exp(O_c(n/\log n))\) off such an exceptional set.

Here are the uniform estimates. Write \(L=\log H\), take \(j=\lfloor .001\log L\rfloor\), \(\delta=4/j\), \(\eta=1-\delta\), \(\kappa=.01\delta\), and now take \(E=\exp(L^{1/10})\), \(R=\lfloor E^{1/(100\cdot4^j)}\rfloor\), \(K=2^{j+4}\), \(\sigma=.01\). These are only used for sufficiently large \(Y\). The sieve level \(W^{1/4}\) has fixed logarithmic ratio \(25\) to \(H^\kappa\); its product is \(O_D(\log E/(\kappa L)^2)\). The remainder and very small \(b\) deletions are negligible as before; the mean used to delete \(K^{\omega(b)}>E^\sigma\) is \(O(W\exp(O(K\log L)))\), and \(K\log L=o(L^{1/10})\).

For repeated differencing, normalize each correlation by \(T\) and average the absolute value at level \(i\) over the shifts, writing this average \(A_i\). The one-step inequality and Cauchy–Schwarz give \(A_i^2\le C(R^{-1}+A_{i+1})\) with one absolute \(C\), because \(M_0R=o(T)\) and every active interval has length \(O(T)\). Iteration bounds \(A_0\) by a fixed constant times \((R^{-1}+A_j)^{1/2^j}\). The uniform logarithm of the real-phase variation bound is at most
\[
 (5\eta-3)L+j(3\kappa-\delta)L+O_D(jL^{1/10}+j\log j)\le-L.
\]
The \(j\log j\) term covers the factorial in the derivative. The stationary numerator degree is at most \(2^{j+1}\); after the unit masks its factor is bounded by \(K^{\omega(b)}\). For distinct subsets the differences product satisfies \(\log|\Delta|\le4^j\log(jR)\le .02 L^{1/10}\) for large \(Y\). Also \(s/T\ll E^{-1}\) and \(1/s\le\exp(-.5\delta L)\). Completion therefore still gives \(O(E^{-1/2})\) on the good tuples, and the excluded proportion is \(O(4^j/R)\). Even after the \(2^j\)-th root this is a saving \(\exp(-L^{1/10-.001\log 8+o(1)})\), sufficient for the same logarithmic discrepancy. Finally \(W=\exp(\delta L)=\exp((2000+o(1))\log Y/\log\log Y)\) and the extra factors in the image interval are at most \(\exp(O(L^{1/10}))\). Thus length \(\exp(-2100\log Y/\log\log Y)\) fits in the same short phase windows. The sieve deletion dominates.
