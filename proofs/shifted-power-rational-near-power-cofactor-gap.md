# A uniform rational near-power gap for actual shifted-power cofactors

AI-assisted proof note, 30 December 2026. Unconditional classical Ridout. This is a quantitative restriction on shapes of genuine removed-power cofactors, not an exclusion of all square owners or a solution of Erdős #1102.

## 1. Uniform rational gap

Fix integers \(A\ge2\), \(c\ne0\), \(r\ge2\), \(e\ge1\) with \(r\mid e\), and a positive rational \(a\). Let
\[
 B^e\mid A^n+c,\qquad R=(A^n+c)/B^e>0,
\]
with integers \(B\ge1,n\ge1\). For a nonnegative rational \(x=u/v\) in lowest terms, write \(v_A\) for the largest divisor of \(v\) supported on primes dividing \(A\), and \(v_*=v/v_A\). For every \(\epsilon>0\) there is a constant \(C>0\), depending only on \(A,a,r,\epsilon\), such that either
\[
 B^e a x^r=A^n
\tag{1}
\]
or
\[
 \boxed{\quad
 |R-a x^r-c/B^e|
 \ge C\frac{A^{(1-1/r-\epsilon)n}}{B^e v^{1+\epsilon}v_*}.
 \quad}
\tag{2}
\]
In the exceptional exact case (1), writing \(D=\operatorname{den}(a)\), one has
\[
 B^e\le Dv^r |c|.
\tag{3}
\]
In particular, a fixed-denominator menu of rational approximants cannot give the exact case at unbounded actual owners. The estimate imposes no upper bound on \(B\) or \(v\). A finite set of coefficients \(a\), or coefficients in fixed rational \(r\)-power classes after absorbing the rational power into \(x\), can be treated uniformly.

Proof. Write \(n=rm+j\), \(0\le j<r\), and set
\[
 y=\frac{B^{e/r}x}{A^m},\qquad \alpha=(A^j/a)^{1/r}>0.
\]
The reduced denominator \(q\) of \(y\) divides \(vA^m\); its part \(q_*\) coprime to \(A\) divides \(v_*\). If \(y\) is not in the fixed interval \([\alpha/2,2\alpha]\), then \(|ay^r-A^j|\) is bounded below by a positive constant, and (2) follows at once. Within that interval the height of \(y=P/q\) is comparable to \(q\).

For irrational algebraic \(\alpha\), [Ridout's theorem](https://doi.org/10.1112/S0025579300001182) states that for a fixed finite set \(S\) of rational primes and \(\xi>0\), there are only finitely many reduced rationals \(P/q\) with
\[
 |\alpha-P/q|\prod_{\ell\in S}|P|_\ell |q|_\ell
 <\max(|P|,q)^{-2-\xi}.
\]
Take \(S\) to be the primes dividing \(A\). The product is at most \(q_*/q\). It follows, absorbing the finitely many exceptional rationals into the positive constant, that whenever \(y\ne\alpha\),
\[
 |y-\alpha|\gg_{A,a,r,\xi} q^{-1-\xi}/q_*
 \ge (\text{constant})\, A^{-(1+\xi)m}v^{-1-\xi}v_*^{-1}.
\]
For rational \(\alpha\), rational spacing gives the stronger lower bound \(1/(q\operatorname{den}\alpha)\) unless \(y=\alpha\). The constants may be made uniform over the finitely many \(j\). On the fixed interval the difference \(|ay^r-A^j|\) is at least a positive constant times \(|y-\alpha|\), by the mean-value theorem. Therefore
\[
 |B^e a x^r-A^n|=A^{rm}|ay^r-A^j|
 \gg A^{(r-1-\xi)m}v^{-1-\xi}v_*^{-1}.
\]
Choose \(0<\xi\le\epsilon\) and use \(m=(n-j)/r\); dividing by \(B^e\) proves (2). Equality is exactly (1). In that case, clearing denominators gives \(B^e\mid Dv^r A^n\). But \(B^e\mid A^n+c\), so \(B^e\mid Dv^r c\), proving (3). No hypothesis that \(B\) is prime, coprime to \(A\), or subexponential has been used.

If \(\alpha\) is rational, the same calculation with rational spacing gives the effective lower bound \(\gg A^{(1-1/r)n}/(B^e v)\); the irrational case is generally ineffective.

## 2. Sparse-tail polynomial and approximate cofactor tubes

Let \(G\in\mathbb Q[T]\) be fixed of degree \(k\ge1\) and positive leading coefficient. Put \(d=rk\), fix a real \(0\le s<(r-1)k\), and let \(h=(r-1)k-s>0\). For any fixed \(M>0\) consider actual cofactors satisfying
\[
 |R-aG(Y)^r|\le M Y^s,
 \qquad Y\ge1\text{ integral}.
\tag{4}
\]
For any \(\delta>0\), no such sequence with \(n\to\infty\) and \(B\to\infty\) can satisfy
\[
 \boxed{\quad B\le A^{(rh/[e(d+rh)]-\delta)n}.\quad}
\tag{5}
\]
Indeed, (5) forces \(R\) to grow exponentially. By (4), \(Y\to\infty\), \(G(Y)>0\) eventually, and \(Y\asymp (A^n/B^e)^{1/d}\). The rational denominator of \(G(Y)\) is bounded by a fixed constant. Equality (1) is excluded for growing \(B\) by (3). Apply (2) with \(x=G(Y)\) and arbitrarily small fixed \(\epsilon>0\). The left hand side is at most \(M Y^s+|c|/B^e\ll Y^s\). Thus
\[
 A^{(1-1/r-\epsilon)n}\ll B^eY^s
 \ll A^{(s/d)n}B^{e(1-s/d)}.
\]
For \(\beta=rh/[e(d+rh)]\) one has the identity
\[
 s/d+\beta e(1-s/d)=1-1/r.
\]
Consequently (5) makes the right hand side at most a fixed constant times \(A^{(1-1/r-\delta e(1-s/d))n}\), contradicting the strict lower exponent for \(\epsilon<\delta e(1-s/d)\).

This genuinely uses the degree of the residual, not merely the degree of the original polynomial. If a fixed polynomial \(F=aG^r+E\) has \(\deg E=s<(r-1)k\), then every equation \(B^e F(Y)=A^n+c\) falls under (4). The ordinary polynomial-part expansion in [the preceding rigidity note](shifted-power-polynomial-cofactor-ridout.md) gives the case \(h=1\); the sparse residual improves it whenever \(h>1\). If \(E\equiv0\), no growing-owner hypothesis or height restriction is needed: (1) would give \(c=0\), and (2) with \(R=aG(Y)^r\) (use \(x=|G(Y)|\) if necessary) would give \(|c|\gg A^{(1-1/r-\epsilon)n}\), impossible.

### Direct near-monomial consequence

Take \(G(Y)=Y\), so \(d=r\). If \(R\) is within bounded distance of a fixed rational multiple of an \(r\)-th power, then \(s=0\), \(h=r-1\); the owner cutoff is \(B\le A^{((r-1)/(er)-\delta)n}\). More generally if \(|R-aY^r|\le M Y^s\) with \(0\le s<r-1\), the cutoff becomes
\[
 B\le A^{((r-1-s)/(e(r-s))-\delta)n}.
\]
For example, at an actual cube divisor of \(2^n+c\) (\(r=e=3\)), a cofactor at bounded distance from any fixed positive rational cube class is excluded through \(B\le2^{(2/9-\delta)n}\), an improvement over the \(2^{(1/6-\delta)n}\) generic degree-three polynomial range.

## 3. Continued-fraction period growth in the incompatible quadratic phase

A different consequence excludes all bounded-period scaled quadratic cofactors, not just individual near-square polynomial profiles. Fix an integer \(a\ge1\) and a residue \(j\in\{0,1\}\) for which \(a A^j\) is not a rational square. On actual square-owner rows
\[
 n\equiv j\pmod2,\qquad B^2\mid A^n+c,\qquad
 R=(A^n+c)/B^2,\qquad \theta=\sqrt{aR},
\]
put \(N=A^n\). For sufficiently large \(n\), \(\theta\) is irrational: otherwise it is integral (since \(aR\) is integral), and (2), with coefficient \(1/a\), \(e=r=2\), and \(x=\theta\), would force \(|c|\gg N^{1/2-\epsilon}\). Exact equality (1) is impossible on this phase.

**Period exclusion.** For every fixed positive integer \(L\) and \(\delta>0\), no sufficiently late such row has regular continued-fraction period length of \(\theta\) at most \(L\) if
\[
 \boxed{\quad B\le N^{1/[4\max(1,L-1)]-\delta}.\quad}
\tag{6}
\]
In particular, if \(\log B=o(n)\), the period length tends to infinity. This includes a fixed integer multiplier \(a\) for either parity, provided its square class is incompatible with that of \(A^n\). For example, for the unscaled cofactor of \(2^n+c\) take odd \(n\), and for the doubled cofactor take even \(n\).

Proof. Suppose \(B\le N^{1/4}\). Fix \(0<\eta<1/4\). For any convergent \(u/v\) of \(\theta\) with \(v\le N^{1/4-\eta}\), (2) gives, for sufficiently small fixed \(\epsilon>0\),
\[
 |R-(u/v)^2/a|
 \gg \frac{N^{1/2-\epsilon}}{B^2 v^{2+\epsilon}}.
\]
Indeed the subtracted correction \(|c|/B^2\) is negligible, since \(N^{1/2-\epsilon}/v^{2+\epsilon}\to\infty\) uniformly in this range. Convergents are nonnegative here, and \(\theta+u/v\ll \sqrt N/B\) since \(\theta\) grows and their distance from \(\theta\) is at most 1. Factoring the difference of squares yields
\[
 |\theta-u/v|\gg \frac{N^{-\epsilon}}{Bv^{2+\epsilon}}.
\]
The regular continued-fraction upper approximation bound \(|\theta-u/v|<1/(b v^2)\) for the next digit \(b\) now implies
\[
 b\ll B N^\epsilon v^\epsilon\ll B N^{2\epsilon}.
\tag{7}
\]
All constants are uniform in the actual row and convergent (but depend on the fixed parameters and margin).

Let \(q_i\) be the denominator of the \(i\)-th convergent, with \(q_0=1,q_{-1}=0\). Under (6), choose \(\epsilon,\eta>0\) small in terms of \(L,\delta\). Inductively applying (7) to \(q_i\), the denominator recursion gives
\[
 q_i\le (C B N^{2\epsilon}+1)^i\le N^{1/4-\eta}\qquad(0\le i\le L-1).
\]
For \(L=1\) the induction is empty and \(q_0=1\) suffices. The choice is possible because \((L-1)(1/[4\max(1,L-1)]-\delta)<1/4\) when \(L>1\). If the minimal period length is \(\ell\le L\), the classical continued fraction of the square root of a nonsquare positive integer has final period digit \(2\lfloor\theta\rfloor\). By (7) applied to \(q_{\ell-1}\), that digit is \(O(BN^{2\epsilon})\). But it is \(\asymp \sqrt N/B\), so \(B^2\gg N^{1/2-2\epsilon}\), contradicting (6) for small enough \(\epsilon\).

For \(B=N^{o(1)}\), the same argument, with arbitrarily small fixed \(\epsilon\), even shows that every fixed-position noninitial continued-fraction digit is \(N^{o(1)}\). The incompatible phase is essential: in a compatible phase the genuine rational anchor in (1) can have an exponentially large next digit, and (7) is not asserted there.

## 4. The compatible phase: mandatory giant continued-fraction digit at every owner height

The opposite power phase has a precise, different behavior. Quadratic rational-anchor convergence and giant digits already occur in [the dyadic +3 rational-ray note](dyadic-rational-ray-and-cofactor-certificates.md) and [Farey transfer](shifted-power-plus3-square-root-farey-transfer.md). Here the higher-power case, all-height uniformity, and full denominator corridor complement the incompatible-phase exclusion. Keep \(A,c,r,e,a\) as in §1 and restrict \(n=rm+j\) to a fixed residue with \(\alpha=(A^j/a)^{1/r}\in\mathbb Q\). Write \(N=A^n\), \(t=e/r\), and
\[
 \theta=(R/a)^{1/r},\qquad x_0=\alpha A^m/B^t.
\]
Let \(q_0\) be the reduced denominator of \(x_0\). At every sufficiently late actual owner:
* \(q_0\asymp B^t\), \(\theta\) is irrational, and \(x_0\) is a regular continued-fraction convergent of \(\theta\).
* Its next partial quotient \(b_0\) satisfies
\[
 b_0\asymp N^{1-1/r}/B^t.
\tag{8}
\]
For \(r\ge3\), this is uniformly at least a constant times \(N^{1-2/r}\), even when the owner has full exponential height. For \(r=2\), it is \(\asymp\sqrt R\), which likewise tends to infinity uniformly over actual owners.
* For a fixed sufficiently small \(\kappa>0\), any other rational \(u/v\ne x_0\) with \(1\le v\le\kappa N^{1-1/r}\) satisfies
\[
 |\theta-u/v|\ge1/(2q_0v).
\tag{9}
\]
Thus any other convergent in this entire denominator range has \(v<2q_0\), and its next digit is at most \(2q_0/v\). The denominator immediately after the anchor is \(\asymp N^{1-1/r}\). There is a genuine jump across the intervening denominator scales.

Proof. The valuation of \(B\) at every prime of \(A\) is bounded by the corresponding valuation of \(c\) for all large \(n\). In reducing the fraction \(\alpha A^m/B^t\), the cancellation with \(B^t\) is therefore bounded by a fixed factor (the numerator and denominator of fixed \(\alpha\) contribute only another fixed factor). This gives \(q_0\asymp B^t\).

If \(\theta\) is rational, its reduced denominator is bounded in terms of fixed \(a\) because \(a\theta^r=R\) is integral. Applying (2) with \(x=\theta\), where (1) is impossible since \(c\ne0\), contradicts \(|c|\gg N^{1-1/r-\epsilon}\) for large \(n\). In fact \(R\to\infty\) uniformly over actual owners: otherwise some fixed positive integer \(R_0\) recurs infinitely, and the same application of (2) with coefficient \(a=R_0\), \(x=1\) gives that contradiction.

By the mean-value theorem at \(N\), since \(c\ne0\) is fixed,
\[
 |\theta-x_0|\asymp
 \frac{1}{B^t N^{1-1/r}},\qquad
 q_0^2|\theta-x_0|\asymp \frac{B^t}{N^{1-1/r}}.
\]
As \(B^e\le N+c\), the latter tends to zero for \(r\ge3\), by the bound \(O(N^{2/r-1})\). For \(r=2\) it is \(O(R^{-1/2})\), again tending to zero. Legendre's criterion therefore makes \(x_0\) a convergent. The standard upper and lower convergent errors in terms of the next partial quotient \(b_0\) are between \(1/((b_0+2)q_0^2)\) and \(1/(b_0q_0^2)\). This proves (8) with fixed constants, and the denominator recursion gives the asserted next denominator.

Finally, distinct reduced rationals have distance at least \(1/(q_0v)\). Subtract the anchor error: if \(v\le\kappa N^{1-1/r}\) with sufficiently small fixed \(\kappa\), that error is at most \(1/(2q_0v)\). This proves (9); comparing to the upper convergent error \(<1/v^2\), or to \(<1/(bv^2)\) for a specified next digit \(b\), gives the remaining conclusions.

This compatible-phase description is elementary once eventual irrationality and unbounded cofactor size have been established by the gap lemma. It isolates a mandatory rational anchor rather than imposing an arbitrary low-complexity condition on the cofactor.

## Scope

The distance bound is uniform for all actual removed powers and rational approximants, even when their heights are exponential. It excludes growing owners in the stated near-power tubes and bounded continued-fraction periods in the incompatible phase, and isolates the mandatory giant-digit anchor in the compatible phase over the specified denominator corridor. It complements, rather than supersedes, the [parity-compatible elementary Pell exclusion](shifted-dyadic-actual-near-square-cofactor-pell.md), which reaches other square-owner ranges by exploiting the exact shape of the Pell field. No claim is made about an arbitrary cofactor's distance to the union of all possible power classes, or about infinitely many squarefree fixed shifts.
