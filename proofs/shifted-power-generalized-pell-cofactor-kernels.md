# Centered cofactor kernels: a generalized-Pell bound without a ramification condition

**Scope.** This note bounds a class of actual ordinary prime-square divisors of a fixed shift \(2^n+c\). There is no claim of a whole-row theorem or of squarefree infinitude. The proof uses an unconditional distribution theorem for Pell units, and does not require \(c\) to divide the centered constant.

Fix a positive odd integer \(c\). Put \(n=2m+u\), \(u\in\{0,1\}\). For a prime \(p>X\) with \(p^2\mid 2^n+c\), take any integer representative \(r\equiv 2^m\pmod{p^2}\). Set
\[
h=\frac{2^u r^2+c}{p^2},\qquad 2^u h=Dv^2
\]
with \(D,v\ge1\), \(D\) squarefree. Call the prime ordinary if \(\operatorname{ord}_{p^2}(2)=p\operatorname{ord}_{p}(2)\). The centered representative has \(|r|\le(p^2-1)/2\), but the estimate below simultaneously includes many choices of representative.

## Bound

Let \(X\) be sufficiently large depending on \(c\), \(P\ge X\), \(K\ge2\), and \(1\le L\le X/4\). Count the pairs \((n,p)\) with
\[
X<n\le2X,\quad X<p\le P,\quad p\text{ ordinary},\quad p^2\mid 2^n+c
\]
for which at least one representative \(|r|\le Lp^2\) gives \(D\le K\). Their number is
\[
\ll_c \frac{K}{\sqrt{\log(2K)}}+
  (\log(2P))\frac{K\sqrt{\log\log(16K)}}{(\log(2K))^2}.
\tag{1}
\]
In particular any fixed \(0<\beta<1\), \(\zeta>0\), give a density-one exclusion of this class up through \(P=\exp(X^\beta)\) for \(K=X^{1-\beta}(\log X)^{2-\zeta}\). This holds simultaneously for all representatives with \(|r|\le Lp^2\), not just for the centered one. Alternatively, for fixed \(A\ge1\) and \(P=X^A\), the same density-one conclusion holds at \(K=X(\log X)^{1/2-\zeta}\).

## Proof

1. **Actual witness to a bounded Pell point.** Write \(C=2^u c\), \(x=2^u|r|\), \(y=pv\). Then
   \[
           x^2-Dy^2=-C .
   \]
   The case \(D=1\) has finitely many points by \((y-x)(y+x)=C\), hence gives none for \(p>X\) large. For \(D>1\), the real number \(\alpha=x+y\sqrt D=x+\sqrt{x^2+C}\) belongs to \([\sqrt C,O_c(LP^2)]\); its logarithmic range is \(O_c(\log(2P))\). For the centered representative, \(v<p\) for \(p\) large: \(v^2\le 2^u h\le (p^2-1)^2/p^2+2c/p^2<p^2\). Thus \(p\) is the largest prime factor of \(y\) there. For the entire permitted representative range \(y\le 3Lp^2\) for \(X\gg_c1\). A fixed \((u,D,x,y)\) can arise from at most two different primes in the count: if \(p_1<p_2<p_3\) all give this point then \(y\ge p_1p_2p_3>Xp_1^2\), but the representative for \(p_1\) gives \(y\le3Lp_1^2<Xp_1^2\). Each fixed ordinary \(p>X\) gives at most one \(n\in(X,2X]\), because the square-hit period is \(p\operatorname{ord}_{p}(2)>X\). These arguments also bound the number of pairs when one chooses an arbitrary representative witness for each pair.

2. **Uniformly many orbits and sparse squarefree kernels.** In the maximal order of \(\mathbb Q(\sqrt D)\), the principal ideal \((\alpha)\) has absolute norm \(C\). By ideal factorization there are at most \(\prod_{\ell^e\parallel C}(e+1)=\tau(C)\) ideals of norm \(C\): a split prime admits the \(e+1\) allocations, and inert or ramified primes allow at most one. Two positive generators of norm \(-C\) of the same ideal differ by a positive unit of norm \(+1\). Let \(\eta_D^+>1\) be the smallest such unit, and let \(\varepsilon_D>1\) be the smallest solution to the ordinary integral Pell equation, viewed as a unit in \(\mathbb Z[\sqrt D]\). Some positive power of \(\eta_D^+\) of exponent at most three belongs to \(\mathbb Z[\sqrt D]\): the maximal ring modulo \(2\) has unit group of order at most three, and congruence to \(1\) there suffices. Consequently \(\log\eta_D^+\ge(\log\varepsilon_D)/3\). Counting all generators, even those not integral in the smaller order, bounds the points for this \(D\) by
   \[
      O_c\!\left(1+\frac{\log(2P)}{\log\varepsilon_D}\right).
   \]
   Also every prime \(\ell\mid D\) with \(\ell\nmid 2c\) satisfies the nonzero-square test \(x^2\equiv-C\pmod{\ell}\). Thus every such prime splits in the fixed imaginary quadratic field of discriminant associated to \(-C\). The set of possible \(D\le K\) has size \(O_c(K/\sqrt{\log(2K)})\), by the upper-bound sieve omitting inert primes (inert reciprocal-prime sum \(\tfrac12\log\log z+O_c(1)\) by prime number theory in fixed progressions). Concretely one can take a sufficiently small fixed power of \(K\) as sifting limit in the ordinary upper-bound sieve for \([1,K]\); allowing the fixed exceptional primes over \(2c\) does not change this bound.

3. **Sum the reciprocal regulators on this sparse set.** Use Yijie Diao, [On the average of class numbers of indefinite binary quadratic forms](https://arxiv.org/abs/2610.28001), Theorem 1.3. In its notation, for all sufficiently large \(T\), the count of nonsquare \(0<D<T\) with \(\varepsilon_D\le D^\theta\) is \(\ll T^{1-a/\theta^2}\), uniformly for \(3\le\theta\le a\sqrt{\log T/\log\log T}\) for an absolute \(a>0\). In a dyad \(U\le D<2U\), choose \(\theta=\gamma\sqrt{\log U/\log\log U}\) with a sufficiently small fixed \(\gamma>0\). The exceptional set then has size \(O(U/(\log U)^4)\); each exception has \(\log\varepsilon_D\ge(\log U)/2\). On the remaining permitted \(D\), use the bound \(O_c(U/\sqrt{\log U})\) for their number and \(\log\varepsilon_D>\theta\log U\). It follows that in this dyad the sum of \(1/\log\varepsilon_D\) over permitted \(D\) is
   \[
       O_c\!\left(\frac{U\sqrt{\log\log(16U)}}{(\log(2U))^2}\right).
   \]
   Summing dyadically preserves the bound with \(U\) replaced by \(K\): dyads with \(U\le\sqrt K\) contribute \(O(\sqrt K)\), and for larger dyads their logarithmic factors are comparable to those at \(K\) and the \(U\)'s sum to \(O(K)\). This, the orbit bound, and the projection multiplicity give (1).

## Additional all-height consequence with a named effective abc input

If using the explicitly bounded \(\texttt{EffectiveABC.log\_radical\_bound}\) as checked in [Sutherland's verification report](https://math.mit.edu/~drew/abc/), for fixed odd \(c\) and large \(n\) every \(p^2\mid N=2^n+c\) has
\[
\log p\ll_c n/\log_3 n .
\]
Indeed \(\operatorname{rad}(2^n cN)\le\operatorname{rad}(2c)N/p\), and the published height threshold permits \(\eta=A/\log_3 n\) at all sufficiently large \(n\), for a sufficiently large absolute \(A\). This follows by taking three logarithms of the displayed height threshold, which gives \(O(1/\eta)\) with its explicit leading constant. Apply (1) with \(\log P\ll_c X/\log_3 X\) and \(K=\log_3 X\,(\log_4 X)^{2-\zeta}\). The bad count is \(o_c(X)\), for every fixed \(\zeta>0\), now without an artificial prime-height cap. Iterated logs are natural logarithms and these statements concern sufficiently large \(X\).

The argument discards neither common base-2 Wieferich owners nor ordinary owners with unrestricted \(D\). In particular even the all-height form only treats the specified centered-cofactor kernels. For ramified centered constants the additional divisibility of Pell denominators can give a different, larger \(K\) in some ranges; the point here is to bypass the ramification assumption entirely.