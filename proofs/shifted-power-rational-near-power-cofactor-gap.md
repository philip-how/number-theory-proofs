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

This genuinely uses the degree of the residual, not merely the degree of the original polynomial. If a fixed polynomial \(F=aG^r+E\) has \(\deg E=s<(r-1)k\), then every equation \(B^e F(Y)=A^n+c\) falls under (4). The ordinary polynomial-part expansion in [the preceding rigidity note](shifted-power-polynomial-cofactor-ridout.md) gives the case \(h=1\); the sparse residual improves it whenever \(h>1\). If \(E\equiv0\), no growing-owner hypothesis or height restriction is needed: (1) would give \(c=0\), and (2) with \(R=aG(Y)^r\) would give \(|c|\gg A^{(1-1/r-\epsilon)n}\), impossible.

### Direct near-monomial consequence

Take \(G(Y)=Y\), so \(d=r\). If \(R\) is within bounded distance of a fixed rational multiple of an \(r\)-th power, then \(s=0\), \(h=r-1\); the owner cutoff is \(B\le A^{((r-1)/(er)-\delta)n}\). More generally if \(|R-aY^r|\le M Y^s\) with \(0\le s<r-1\), the cutoff becomes
\[
 B\le A^{((r-1-s)/(e(r-s))-\delta)n}.
\]
For example, at an actual cube divisor of \(2^n+c\) (\(r=e=3\)), a cofactor at bounded distance from any fixed positive rational cube class is excluded through \(B\le2^{(2/9-\delta)n}\), an improvement over the \(2^{(1/6-\delta)n}\) generic degree-three polynomial range.

## Scope

The distance bound is uniform for all actual removed powers and rational approximants, even when their heights are exponential. It excludes growing owners in the stated near-power tubes, and it complements, rather than supersedes, the [parity-compatible elementary Pell exclusion](shifted-dyadic-actual-near-square-cofactor-pell.md), which reaches other square-owner ranges by exploiting the exact shape of the Pell field. No claim is made about an arbitrary cofactor's distance to the union of all possible power classes, or about infinitely many squarefree fixed shifts.
