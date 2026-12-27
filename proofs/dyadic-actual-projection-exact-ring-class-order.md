# Exact oriented split-two class order in the natural odd-conductor projection order

This is an elementary, unconditional result at actual compatible factors. It gives exact class-order and fundamental-unit saturation in a particular quadratic order, not necessarily in the maximal order. The possible maximal-order deficit is exactly a conductor-kernel phenomenon. In particular it does not exclude actual square factors.

Fix a positive odd nonsquare \(c\), and let \(F=2^n,\ 2\le x\mid F+c\) be odd, with \(y=(F+c)/x\) and a sign \(\sigma=\pm1\) satisfying \(c\mid L=y+\sigma x\). Put
\[
A=y-\sigma x,\quad
\Delta=L^2-4\sigma c=A^2+4\sigma F,\quad
\lambda=(L+\sqrt\Delta)/2,\quad
\alpha=\lambda-\sigma x.
\]
Here \(N\lambda=\sigma c\), \(N\alpha=-\sigma F\). Let \(t=v_2(c-\sigma x^2)\), finite since \(c\) is positive nonsquare. As \(xA=F+c-\sigma x^2\) and \(x\) is odd, \(v_2(A)=t\) whenever \(n>t\). Set \(N=n-2t\). In what follows assume \(n>2t+3\), \(x<F^{1/2}\) with the asymptotic margins specified below, and \(n\) large. Then \(L\sim F/x\), \(\Delta>0\) is nonsquare because rational integral roots of \(T^2-LT+\sigma c\) would have bounded sum (fixed nonzero product), and \(K=\mathbb Q(\sqrt\Delta)\) is real quadratic.

The element \(\kappa=\alpha/2^t\) has integer trace \(A/2^t\), odd, and integer norm \(-\sigma 2^N\), so is integral (its displayed rational trace/norm are the coefficients of its monic equation). Define
\[
\mathcal O=\mathbb Z[\kappa],\qquad
\delta=\operatorname{disc}(\mathcal O)
=\Delta/2^{2t}=(A/2^t)^2+4\sigma 2^N\equiv1\bmod8.
\tag{1}
\]
The congruence holds since the first term is an odd square and \(N>3\). The field is real quadratic with discriminant \(d_K\), and \(\delta=f^2d_K\) where \(f\ge1\) is the conductor integer of this quadratic order. Both \(f\) and \(d_K\) are odd, so \(\mathcal O\) is maximal locally at 2, and 2 splits there. Equivalently the monic polynomial of \(\kappa\) reduces to \(T(T-1)\) mod 2, with two simple roots. Orient the invertible prime ideal \(\mathfrak q\) of \(\mathcal O\) above 2 toward the root of valuation \(N\). The other root has valuation zero since their trace is odd and product has valuation \(N\). Then
\[
\kappa\mathcal O=\mathfrak q^N. \tag{2}
\]
Indeed the two local valuations of \(\kappa\) are \(N,0\) and at every rational prime other than 2 multiplication by \(\kappa\) has unit determinant (its norm), hence \(\kappa\) is a unit of the localized order there. All ideal classes here are classes of invertible fractional \(\mathcal O\)-ideals modulo principal fractional \(\mathcal O\)-ideals.

## 1. Unconditional exact saturation in the order

Put \(\varepsilon=\lambda^2/c\), \(\theta=\lambda/\sqrt c\) at the large real embedding. Since \(\lambda=2^t\kappa+\sigma x\in\mathcal O\) and \(c\mid L\), the expression
\[
\varepsilon=(L/c)\lambda-\sigma
\]
is in \(\mathcal O\). Its conjugate is also in \(\mathcal O\), and its norm is 1, so it is a totally positive unit \(>1\) for large \(n\).

Every nonrational element \(\gamma\) of \(\mathcal O=\mathbb Z+\mathbb Z\kappa\) has \(|\gamma-\bar\gamma|\ge\sqrt\delta\). In particular every positive-at-the-chosen-embedding unit \(u>1\) of the order satisfies \(u\ge\sqrt\delta/2\) (using \(|\bar u|=1/u\)). If \(\varepsilon=u^k\) with \(u\) a fundamental unit of the order, then \(k\ge3\) is impossible whenever
\[
\log F-\log x-3t\log2\longrightarrow+\infty,
\tag{3}
\]
because \(3\log(\sqrt\delta/2)-\log\varepsilon
=\log F-\log x-3t\log2-O_c(1)\). Here \(\sqrt\delta\asymp_c F/(x2^t)\) and \(\varepsilon\asymp_c F^2/x^2\). An even exponent is also impossible for large labels: if \(\varepsilon=u^{2j}\), then \(\lambda u^{-j}=\sqrt c\) in the chosen real embedding and hence as an algebraic element of \(\mathcal O\). This nonrational element has conjugate difference \(2\sqrt c\), contradicting \(\sqrt\delta\to\infty\). Thus \(\varepsilon\) is fundamental in \(\mathcal O\), with no norm-negative unit in that order.

Now let \(h\mid N\) be the order of \([\mathfrak q]\) in \(\operatorname{Pic}(\mathcal O)\). A generator \(\gamma\) of \(\mathfrak q^h\) is in \(\mathcal O\) since the ideal is integral; its absolute norm is \(2^h\). Use the half-step normalized logarithm \(\log\theta\) to balance its embeddings: choose \(a\in\mathbb Z\) such that
\[
|\log|\gamma|-(h/2)\log2+a\log\theta|\le\tfrac12\log\theta.
\]
Write \(a=2b+e\) with \(e\in\{0,1\}\). Multiplying \(\gamma\) by \(\varepsilon^b\lambda^e\) implements this normalized adjustment. The result is an integral element of \(\mathcal O\), has norm of absolute value \(c^e2^h\), and both real embeddings at most \(\sqrt{c2^h\theta}\) in absolute value. This operation is legitimate without any assumption that the ideal of \(\lambda\) is invertible at primes dividing the conductor: only \(\lambda\in\mathcal O\) and its odd norm are used. In particular it is a 2-adic unit, and the two split-two valuations of the resulting element remain \(h,0\), so the result is nonrational. The order's conjugate difference bound gives
\[
\delta\le4c2^h\theta,\qquad
h\ge N-\log_2 x-O_c(1). \tag{4}
\]
If \(N/2-\log_2x\to+\infty\), the last inequality implies \(h>N/2\); since \(h\mid N\), \(h=N\).

Both sufficient margins hold for every polynomial-height actual \(x\le n^A\), for fixed \(A\), since \(t\le2\log_2x+O_c(1)\). More generally for any fixed \(\eta<1/7\) they hold uniformly for \(x\le F^\eta\): (3) is at least \((1-7\eta)\log F-O_c(1)\), while \(N/2-\log_2 x\ge n/2-3\log_2x-O_c(1)\). For the exact class-order conclusion alone \(\eta<1/6\) suffices. The integral/splitting assumptions used in (1) hold automatically for large \(n\) under these ranges.

For \(c=3\) the sign is automatically compatible, \(\sigma=(-1)^{n+1}\), and \(t=1\) for odd rows, \(t=2\) for even rows since \(x\) is odd. Therefore both margins hold for every fixed \(\eta<1/2\) uniformly for actual \(x\le F^\eta\). This proves, in particular, exact order \(N=n-2t\) in the natural odd-conductor order for every actual prime-square owner \(x=p^2\le F^\eta\) in that range, with no ABC or logarithm theorem.

The narrow invertible-ideal class order in \(\mathcal O\) is \(2N\) for \(\sigma=+1\) and \(N\) for \(\sigma=-1\). Indeed any generator of \(\mathfrak q^N\) is a unit times \(\kappa\), which has norm \(-\sigma2^N\). All units of this order have positive norm by the fundamental-unit conclusion, so negative-norm generators cannot be made totally positive, while positive-norm generators can be made so by sign. Squaring gives a totally positive generator in the former case.

## 2. Maximal-order deficit lies entirely in the conductor kernel

Let \(O_K\) be the maximal order, \(Q_2=\mathfrak q O_K\), \(r\) its ordinary class order and \(j=N/r\). Let \(u_K>1\) be the fundamental unit of \(O_K\) and \(\varepsilon=u_K^k\); since \(\varepsilon\) is fundamental in \(\mathcal O\), \(k=[O_K^\times:\mathcal O^\times]\).

For \(f>1\), extension to the maximal order gives the usual conductor sequence
\[
1\to O_K^\times/\mathcal O^\times
\to (O_K/fO_K)^\times/(\mathbb Z/f\mathbb Z)^\times
\to \operatorname{Pic}(\mathcal O)\to\operatorname{Cl}(O_K)\to1 .
\tag{5}
\]
One way to see the middle portion is to represent the ideal groups by ideals prime to \(f\) (extension/contraction is a bijection there), then compare principal equivalence: a principal maximal-order ideal \((a)\) with \(a\) a unit at primes over \(f\) has trivial contracted class exactly when its generator can be modified by a maximal-order unit to have residue in \((\mathbb Z/f\mathbb Z)^\times\), the residue units of \(\mathcal O=\mathbb Z+fO_K\). All residue units lift to a maximal-order integer unit at primes over \(f\). The kernel of the unit map consists exactly of units of \(\mathcal O\), since both their element and inverse have rational unit residue. These observations give (5). For \(f=1\) the orders coincide and the kernel is trivial.

The finite residue quotient at a prime power \(q^a\parallel f\) has order \(q^{a-1}(q-\chi_{d_K}(q))\): modulo \(q\) the maximal quadratic algebra has respectively split, inert or ramified unit counts \((q-1)^2,q^2-1,q(q-1)\); lifting to \(q^a\) contributes \(q^{2a-2}\), and dividing by rational units removes \(q^{a-1}(q-1)\). CRT therefore gives
\[
\#\ker(\operatorname{Pic}\mathcal O\to\operatorname{Cl}O_K)
=\frac{1}{k}\prod_{q^a\parallel f} q^{a-1}(q-\chi_{d_K}(q)).
\tag{6}
\]
This also matches the usual quadratic relative class number formula, valid for real and imaginary orders (see e.g. the order preliminaries of [Clark et al., CM elliptic curves: volcanoes, reality and applications](https://math.mit.edu/~drew/vantage/ClarkPaper.pdf#page=11)). The convention for \(f=1\) is empty product 1, \(k=1\).

Since the ring-order class has exact order \(N\), its \(r\)-th power has exact order \(j=N/r\) and belongs to this kernel. Thus \(j\) divides the integer in (6). When \(f=1\), the maximal class order is automatically \(N\); more generally if \(N\) is coprime to this conductor-kernel size the maximal class order is \(N\). This gives a precise unconditional locus of any maximal-order deficit, not a bound on every conductor value.

## 3. Local conductor test at an actual prime-square owner

For \(c=3\) and \(x=p^e\), \(p\ne2,3\), actual depth \(h=v_p(F+3)\ge e\), the conductor valuation at \(p\) is \(\lfloor v_p(\Delta)/2\rfloor\), because \(d_K=D\) is odd squarefree (its odd discriminant). In any nonfull projection \(e<h\), \(p\mid x,y\), so \(L\equiv0\bmod p\) and \(\Delta\equiv-12\sigma\bmod p\) is a unit. Hence these conductors are prime to their actual owner. For the full projection \(e=h\ge2\), \(p^2\mid x\), \(p\nmid y\), and
\[
p\mid f\quad\Longleftrightarrow\quad
y^2\equiv12\sigma\bmod p^2,\qquad y=(F+3)/p^h .
\tag{7}
\]
This is an extra lifting condition beyond the original square divisor. In particular if \(12\sigma\) is a nonsquare modulo \(p\), \(p\) cannot divide the conductor even of the full projection. A tame residue factor from a different prime of the conductor, or a factor from \(p\pm1\) when (7) holds, can still cause a maximal-order deficit; no generic exclusion is asserted.

## 4. Exact ordinary-owner conductor tail and prime-exponent kernel screen

Let \(p\ne2,3\) be ordinary for base two, with \(d=\operatorname{ord}_p(2)\), so \(v_p(2^d-1)=1\). Fix any \(h\ge2\) for which some row is divisible by \(p^h\). The full progression of such rows is \(n=n_0+kP\), where \(P=d p^{h-1}\) by LTE. Let \(y(k)=(2^{n_0+kP}+3)/p^h\) for nonnegative indices. For \(k\ne k'\),
\[
v_p(y(k)-y(k'))=v_p(2^{(k-k')P}-1)-h=v_p(k-k')
\]
by ordinariness and LTE (swap indices if needed to make the exponent positive). Hence for every \(b\ge1\), \(k\mapsto y(k)\bmod p^b\) is a permutation of the residue classes mod \(p^b\), well-defined by the same valuation formula. If \(P\) is even, the parity of the row is fixed; if \(P\) is odd, the same permutation holds after restricting \(k\) to either parity, by CRT modulo \(2p^b\), since \(p\) is odd. Thus fix any parity present in the progression and the corresponding sign \(\sigma\).

Rows of full depth exactly \(h\) are those with \(y(k)\) a unit modulo \(p\). In the full projection \(x=p^h\), the condition \(p^a\mid f\) (\(a\ge1\)) is exactly
\[
(y(k)+\sigma p^h)^2\equiv12\sigma\bmod p^{2a}.
\]
There are \(r_\sigma\in\{0,2\}\) roots for this congruence, with \(r_\sigma=2\) exactly when \(12\sigma\) is a quadratic residue modulo \(p\); this follows from Hensel lifting since \(p\ne2,3\). Every root for \(y\) is a unit modulo \(p\). By the permutation just proved, the exact fraction of residues in the stipulated parity having full depth \(h\) and satisfying \(p^a\mid f\), relative to all residues of full depth \(h\) in that parity, is
\[
\frac{r_\sigma}{p^{2a}-p^{2a-1}}. \tag{8}
\]
These are local periodic fractions, and hence exact asymptotic relative densities along the stipulated progression and parity. The algebraic projection is defined on all sufficiently large rows there with the fixed divisor \(p^h\). For \(a=1\), in particular, at most \(2/(p^2-p)\) of those full-depth rows have the actual owner in their order's conductor. The nonfull projections always omit it by §3. No density conclusion about varying large owners follows from (8).

An exact finite check used ordinary primes \(5\le p\le31\), depths \(h=2,3\) whenever attainable, and each present parity, enumerating the full square-residue periods \(k\bmod p^2\) (or \(2p^2\) when parity varies). There were 14 attainable prime/depth/parity cases and 3,230 labeled residues. In every case \(y\bmod p^2\) was a permutation within parity, there were \(p^2-p\) full-depth residues, and the conductor-hit count was precisely the residue-root count \(0\) or \(2\).

Finally, the conductor kernel in (5) is a quotient of the CRT residue group, hence its exponent divides the least common multiple of the local group orders. This strengthens the necessary maximal deficit divisibility to
\[
j\mid\operatorname{lcm}_{q^a\parallel f}\left(q^{a-1}(q-\chi_{d_K}(q))\right) \tag{9}
\]
(with lcm 1 for \(f=1\)), in addition to (6). Consequently every prime power \(\ell^b\mid j\) must be supplied by at least one conductor prime \(q\). If \(q\ne\ell\), then necessarily \(\chi_{d_K}(q)=\pm1\), \(q\equiv\chi_{d_K}(q)\bmod\ell^b\), hence \(q\ge\ell^b-1\); if \(q=\ell\), its local factor must have valuation at least \(b\) (in particular requiring conductor depth \(a\ge b+1\) when unramified and \(a\ge b\) when ramified). No local cyclicity assumption is needed. Other conductor primes can still supply any allowed deficit; neither (8) nor (9) rules out the original actual square.
