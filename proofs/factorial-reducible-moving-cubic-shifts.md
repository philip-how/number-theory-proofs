# Sparse factorial equations when a moving cubic shift has a rational root

*AI-assisted proof note.* The cubic count is unconditional. A separate general-degree observation below is conditional on abc.

**Theorem.** Fix a cubic \(P\in\mathbb Z[T]\), \(A>0\), and \(\epsilon>0\). The number of tuples \((n,Z,U,V)\) with \(X\le n\le2X\), \(Z,V\) integers, \(|V|\le X^A\), and \(U\ne0\) rational of numerator and denominator at most \(X^A\) in absolute value, such that
\[
 P(Z)-V=U n!,\qquad P(T)=V\text{ for some }T\in\mathbb Q,
\]
is \(O_{P,A,\epsilon}(X^\epsilon)\) if the depressed linear coefficient \(9a_3a_1-3a_2^2\) is nonzero. If it is zero the number of eligible rows is \(O_{P,A}(1)\).

## 1. Reduce to a depressed cubic and bias a character

Write \(P(Z)=a_3Z^3+a_2Z^2+a_1Z+a_0\). Multiplying by \(27a_3^2\) and using \(w=3a_3Z+a_2\) converts the equation to
\[
 w^3+a w-(t^3+a t)=u n!,\qquad a=9a_3a_1-3a_2^2,\qquad t=3a_3T+a_2.
\]
The rational root theorem for \(P(T)-V\) makes \(t\) integral. It has polynomial height by the ordinary root bound, as does \(u=27a_3^2 U\). If \(a=0\) and \(t\ne0\), first reversing the signs of \(w,t,u\) if necessary and then clearing denominators in \(w^3=u n!+t^3\) by scaling \(w\) gives a polynomial-height case of the [moving odd-power theorem](factorial-moving-odd-power-dyadic-count.md). The theorem gives the claimed \(O_{P,A}(1)\) rows per dyad; it does not count the different choices of \(t\) that can occur at the same index. If \(a=t=0\), choose a prime \(q\in(n/2,n]\) avoiding the numerator and denominator of \(u\); it gives valuation 1, impossible for a cube. In the rest of the proof assume \(a\ne0\).

Factor the depressed cubic difference as
\[
 (w-t)(w^2+wt+t^2+a)=u n!.
\]
The quadratic has discriminant \(\Delta=-3t^2-4a\). Finitely many \(t\) have \(\Delta=0\); these are already covered by the [uniform per-polynomial count](factorial-polynomial-uniform-count-and-multiplicities.md). For other \(t\) write \(\Delta=D s^2\) with signed squarefree \(D\ne0\), and let \(\chi_D\) denote its primitive quadratic character (trivial if \(D=1\)). For primes \(q>2\) with \(\chi_D(q)=-1\) the quadratic factor is a unit, so the entire factorial valuation, up to the denominator of \(u\), goes to \(w-t\). As \(\log |w-t|\le(1/3+o(1))n\log n\), for \(y=X/(\log X)^3\) we obtain
\[
 \sum_{\substack{q\le y\\\chi_D(q)=-1}}\frac{\log q}{q}
 \le (1/3+o(1))\log X .
\]
Here one uses \(v_q(n!)\ge n/q-1\), the total denominator loss \(O(\log X)\), and \(\sum_{q\le y}\log q=O(y)\); omitting \(q=2\) costs only \(O(1)\). Primes dividing the discriminant of the character account for \(O(\log\log X)\) in this sum, since the discriminant has polynomial height (split at \(q=(\log X)^2\)). Mertens therefore gives
\[
 \sum_{q\le y}\chi_D(q)\frac{\log q}{q}\ge (1/3-o(1))\log X.
\]

## 2. Amplification over short exponent intervals

Conductor norms here are ordinary positive integers at most \(X^C\) for a fixed \(C\). Drop \(q\le X^{1/12}\), which reduces the bias by at most \((1/12+o(1))\log X\). Partition the rest, cut off at \(y\), into a fixed number of prime intervals of the form \([X^\alpha,X^\beta]\) with \(\alpha\ge1/12\) and \(\beta-\alpha\le\eta\). A candidate character has one bin with sum at least a fixed positive multiple of \(\log X\), with constant depending on the partition.

For a bin, raise its prime sum to a fixed integer power \(k>24C+1\). The resulting Dirichlet polynomial has length at most \(X^{k\beta}\). By unique factorization at most \(k!\) ordered prime tuples produce each integer, so the squared coefficient norm is bounded by
\[
 k!\left(\sum_{q\ge X^\alpha}\frac{(\log q)^2}{q^2}\right)^k
 =X^{-k\alpha+o(1)}.
\]
The classical multiplicative large sieve thus bounds the number of characters with the indicated large sum by
\[
 (X^{2C}+X^{k\beta})X^{-k\alpha+o(1)}
 \le X^{k\eta+o(1)}.
\]
We have only weakened this bound by dropping the extra logarithmic denominator from the large-sum threshold. Choose the fixed width \(\eta\) sufficiently small for any desired exponent. It follows that the number of candidate signed classes \(D\) is \(O_{P,A,\epsilon}(X^{\epsilon/2})\), including the trivial class if needed.

## 3. Count root parameters within a class

For fixed \(D\), \(3t^2+D s^2=-4a\). If \(D=-3\) this is a product of two integer linear forms equal to a fixed nonzero integer, giving \(O_a(1)\) solutions. Otherwise \(3t+s\sqrt{-3D}\) is an algebraic integer of fixed nonzero norm \(-12a\) in a quadratic field. Uniformly in the field there are \(O_a(1)\) ideals of that absolute norm, by unique prime ideal factorization. Two elements generating the same ideal differ by a unit. Imaginary quadratic fields have boundedly many units; in real quadratic fields the least unit of absolute value greater than 1 is uniformly bounded away from 1. Both real embeddings here have absolute value at most \(X^{O_{P,A}(1)}\), using \(|s|\sqrt{|D|}=\sqrt{|\Delta|}\), and fixed norm bounds them below by a negative power of \(X\). Hence each class \(D\) gives \(O_{P,A}(\log X)\) possible \(t\), uniformly.

For each \(t\), apply the [uniform per-polynomial count](factorial-polynomial-uniform-count-and-multiplicities.md) to \(w^3+a w-(t^3+a t)\), which has polynomial coefficient height and is fixed in this subcount. There are \(O_{P,A}((\log X)^2)\) pairs \((n,w)\), and these determine \(u\). The finitely many discriminant-zero cases satisfy the same bound. The factors of \(\log X\) are absorbed in \(X^\epsilon\).

## 4. Conditional pointwise statement in any fixed degree

Assuming abc, for any fixed \(P\in\mathbb Z[T]\) of degree \(d\ge2\), no such equation with a rational root of \(P(T)-V\) can hold for sufficiently large \(n\) at any fixed polynomial height bound for \(U,V\). To see this, rescale \(Z\) by the leading coefficient and multiply through by its \((d-1)\)-st power; the resulting monic integral polynomial has integer root \(t\) by the rational root theorem. Write it as \((W-t)^e Q(W)\), with \(Q(t)\ne0\). All coefficients and \(t\) have polynomial height. If \(Q\) is constant, valuation 1 at a prime in \((n/2,n]\) avoiding the multiplier is impossible. Otherwise put \(m=\deg Q\ge1\), \(B=(W-t)^m\), \(R=Q(W)-B\). The polynomial in \(W\) defining \(R\) has degree at most \(m-1\) and is nonzero since \(Q(t)\ne0\); at \(|W|=\exp((1/d+o(1))n\log n)\) its value is nonzero by the polynomial-height root bound. The gcd of \(B,Q(W)\) divides \(|Q(t)|^m\), of polynomial height. The radical of \(B Q(W)\) is at most \(e^{O(n)}n^{O(1)}\) from the factorial equation, while \(|R|\ll n^{O(1)}|W|^{m-1}\). Divide \(B+R=Q(W)\) by its gcd and apply abc with fixed \(\varepsilon>0\) satisfying \((m-1)(1+\varepsilon)<m\); the lower size \(|W|^m/n^{O(1)}\) contradicts the upper \((e^{O(n)}n^{O(1)}|W|^{m-1})^{1+\varepsilon}\). This add-on is conditional and does not address shifts whose polynomial has no rational root.
