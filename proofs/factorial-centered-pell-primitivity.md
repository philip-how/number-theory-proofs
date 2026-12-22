# Centered Pell primitivity and paired shifted-factorial kernels

AI-assisted proof note, 22 December 2026. The unconditional arguments use classical prime-number estimates. The last extension explicitly uses the externally certified classical abc inequality. None of the conclusions excludes an isolated prime-square divisor of a fixed translate.

Write \(L_n=\log(n!)\). Let \(C\mid n!\), \(F=n!/C>1\), and
\[
 F^2-1=DY^2,\qquad D=\operatorname{sf}(F^2-1),\qquad
 \varepsilon=F+Y\sqrt D.
\]
Thus \(D>1\) and \(\varepsilon\) is a totally positive integral unit of norm one in \(K=\mathbb Q(\sqrt D)\).

**Theorem.**

1. For any fixed \(\delta>0\), uniformly among *even* \(F=n!/C\) with \(\log C\le(1/4-\delta)L_n\), the unit \(\varepsilon\) is the fundamental unit of the full maximal order, for all sufficiently large \(n\).
2. In particular, the centered fields
\[
 \mathbb Q\big(\sqrt{\operatorname{sf}((n!)^2-c^2)}\big),
 \qquad 0<c<n
\]
are pairwise distinct over all sufficiently large pairs \((n,c)\), even with a moving \(c\). The bound is sharp for injectivity: allowing \(c=n\) produces equal normalized factorials at \((n, n)\) and \((n-1,1)\).
3. These centered fields are also disjoint as a list of quadratic fields from the [one-sided twisted fields](factorial-valuation-mass-pell-primitivity.md#distinct-quadratic-fields-across-factorial-rows-and-shifts) of every sufficiently large pair \((m,s d)\), \(s=\pm1,\ 0<d<m\).
4. With the checked classical abc input, primitivity holds much more generally for *all* divisors \(F\mid n!\) with \(\log F/n\to\infty\), regardless of parity.

Here \(\operatorname{sf}\) denotes the canonical squarefree part, not the radical.

## 1. Unconditional primitivity

Suppose first that \(F\) is even. Let \(u>1\) be the fundamental unit of the maximal order, with norm either sign. If \(\varepsilon\) is a square of an integral unit of norm \(+1\) or \(-1\), let \(t\) be the latter unit's integral trace. The trace of its square is \(t^2-2\) or \(t^2+2\), respectively. Thus \(2F=t^2\mp2\), impossible modulo four. In particular a norm-\(-1\) fundamental unit is impossible, and any nontrivial exponent of \(\varepsilon\) has an odd prime factor \(\ell\).

If \(\varepsilon=z^\ell\), \(z\) a positive norm-one unit, write \(t=\operatorname{Tr}(z)\in\mathbb Z\). For the monic trace polynomial \(T_\ell(t)=z^\ell+z^{-\ell}\) one has
\[
 2F=T_\ell(t)=tR_\ell(t),\qquad
 R_\ell(0)=(-1)^{(\ell-1)/2}\ell .
\]
Indeed the trace polynomials satisfy \(T_0=2,T_1=t,T_{j+1}=tT_j-T_{j-1}\); the displayed constant term follows from this recurrence, or differentiating \(T_\ell(2\cos\theta)=2\cos(\ell\theta)\) at \(t=0\).

For an odd prime \(q\ne\ell\) dividing \(F\) but not \(t\), choose a root \(\alpha\) of \(X^2-tX+1\) modulo \(q\) in \(\mathbb F_{q^2}\). Then \(\alpha^\ell+\alpha^{-\ell}=0\), so \(\alpha^{2\ell}=-1\). The order is \(4\) or \(4\ell\); order \(4\) would give \(t=0\bmod q\). Hence it is \(4\ell\). The two roots are either in \(\mathbb F_q^\times\) or conjugate inverses, so \(q\equiv1\) or \(-1\bmod 4\ell\). Consequently every odd prime \(q\ne\ell\) outside these two progressions which divides \(F\) divides \(t\), and contributes its *full* valuation to \(t\), because \(R_\ell(t)\equiv\pm\ell\bmod q\).

Uniformly over all odd prime \(\ell\), the factorial valuation mass in the progressions \(q\equiv\pm1\bmod4\ell\) is at most \((1/2+o(1))L_n\). For a fixed \(\ell\), the weighted prime number theorem in progressions gives the fraction \(2/\varphi(4\ell)=1/(\ell-1)\). For growing \(\ell\), put \(Q=4\ell\). The primes up to \(Q^2\) in those classes, even bounded by all integers in the classes, contribute \(O(\log^2 Q/Q)\) to \(\sum_q\log q/(q-1)\). Above \(Q^2\), Brun–Titchmarsh and partial summation give \(O(\log n/\varphi(Q))\), uniformly whenever this range is nonempty. Legendre's bound \(v_q(n!)\le n/(q-1)\) proves that the growing-modulus contribution is \(o(L_n)\). For the fixed moduli the same bound gives the required upper limit. The omitted primes \(2,\ell\) cost \(O(n)\) in full valuation mass by the same inequality.

It follows that
\[
 \log t\ge (1/2-o(1))L_n-\log C,\qquad
 \log t\le \ell^{-1}\log(2F)+O(1)
       \le \tfrac13(L_n-\log C)+O(1).
\]
Under the stated bound on \(\log C\), the difference is at least
\((2\delta/3-o(1))L_n>0\). This contradiction proves the fundamental-unit assertion, including in the maximal order.

## 2. Distinct fields and their relation to the one-sided fields

For \(0<c<n\) we can take \(C=c\), since it divides \(n!\). Uniformly in this range \(F\) is divisible by four at large \(n\). Also
\(\operatorname{sf}((n!)^2-c^2)=\operatorname{sf}(F^2-1)=D\).
If two such centered fields coincide, their fundamental positive units coincide, so their traces \(2F\) coincide. But for \(m>n\),
\[
 \frac{m!/d}{n!/c}=\frac{c}{d}(n+1)\cdots m\ge m/d>1.
\]
At the same index, equality fixes \(c\). This proves the joint field injectivity and the indicated boundary collision.

To compare with a one-sided field let \(G=m!/d\) and \(s=\pm1\). Its canonical unit is
\[
 \eta=2G+s+2\sqrt{G(G+s)}.
\]
By the [one-sided primitive-unit theorem (3) and its uniform extension](factorial-valuation-mass-pell-primitivity.md), \(\eta\) is the fundamental totally positive norm-one unit except that it can be its square or fourth power in the positive principal case \(s=+1\). If the centered and one-sided fields coincided, that fundamental norm-one unit would be \(\varepsilon\). For exponent one, the rational coordinates \(F\) and \(2G+s\) have opposite parity. For exponent two, necessarily \(s=+1\), equality of coordinates \(2F^2-1=2G+1\) would give \(G=F^2-1\), odd, again impossible. For exponent four, necessarily \(s=+1\), it would give
\[
 G=4F^2(F^2-1).
\]
This implies \(\log G\sim4\log F\), hence \(m/n\to4\) by Stirling and the small normalization denominators. Choose any prime \(q\in(n/2,n]\) outside the divisors of \(c,d\); there are many such primes by the prime number theorem and \(\log(cd)=O(\log n)\). Its valuation on the right is exactly two, because \(v_q(F)=1\). On the left \(v_q(G)=v_q(m!)\ge3\) for large \(n\). This contradiction proves the separation of the centered fields from the entire one-sided family.

## 3. Exact joint square test in quadratic orders

For the small normalization range \(C=c<n\), \(F\equiv0\bmod4\) implies \(Y\) odd, \(D\equiv7\bmod8\) and \(\mathcal O_K=\mathbb Z[\sqrt D]\). Let \(\mathcal O=\mathbb Z[\sqrt{F^2-1}]\), the order of conductor \(Y\). Since its unit group already contains the full fundamental unit \(\varepsilon\), the unit index is one. The standard quadratic-order class-number formula (ordinary class numbers) therefore gives
\[
 \frac{h(\mathcal O)}{h(\mathcal O_K)}
    =Y\prod_{p\mid Y}\left(1-\frac{\chi_D(p)}p\right),
 \tag{*}
\]
where \(\chi_D\) is the primitive real quadratic character of the field discriminant \(4D\).

For fixed \(c\), every prime divisor of \(F^2-1\) is larger than \(n\) for all sufficiently large \(n\), since all primes at most \(n\) divide \(F\). More generally for \(c<n\) this holds with \(n/2\) in place of \(n\): for \(q\le n/2\), \(q^{v_q(n!)}>n\) for sufficiently large \(n\), so \(q\mid F\). To see the latter bound, split \(q>\sqrt n\), where \(v_q(n!)\ge2\) and \(q^2>n\), from \(q\le\sqrt n\), where \(v_q(n!)\ge\lfloor\sqrt n\rfloor\).

There are \(O(n)\) distinct primes in \(F^2-1\), since their product is at most \(F^2-1\) and they are all greater than \(n/2\). Their reciprocal sum is bounded by that of the first \(O(n)\) primes above \(n/2\). Those primes are \(O(n\log n)\) by the prime number theorem, so Mertens' prime reciprocal estimate gives an \(o(1)\) bound. Thus (*) is \(Y(1+o(1))\) uniformly in \(0<c<n\).

Because \(F-1,F+1\) are coprime odd integers, \(Y\) is exactly the product of their square-part coefficients. The ratio (*) equals one if and only if **both** normalized shifted numbers are squarefree. Otherwise it is at least the least conductor prime minus one. For a fixed positive squarefree \(c\), \(F\pm1\) are coprime to \(c\) eventually, so this is precisely a simultaneous test for \(n!\pm c\). If both signs have a square witness then \(Y>n^2\) and the ratio is at least \((1-o(1))n^2\). An estimate \(h(\mathcal O)/h(\mathcal O_K)=o(n^2)\) on infinitely many rows would consequently prove at least one fixed signed translate squarefree infinitely often. No such upper bound is supplied here.

## 4. A broader primitivity theorem using externally certified abc

Here no parity restriction is needed. For a prime-factor-smooth integer \(F>1\), suppose its canonical unit is a proper power \(u^e\) with \(e\ge2\), where \(u>1\) is the fundamental unit of norm \(+1\) or \(-1\). A real quadratic algebraic integer has a representation \((a+b\sqrt D)/2\), with integers \(a,b\), \(b\ne0\) for a nonrational unit. Hence
\[
 \sqrt D\le |u-u'| \le u+u^{-1}\ll u
       \le (2F)^{1/e}.
\]
In particular \(D\ll F\). For any positive integer \(N\), \(\operatorname{rad}(N)\le\sqrt{N\,\operatorname{sf}(N)}\), by its prime valuations. Therefore
\[
 \operatorname{rad}(F^2-1)\ll F^{3/2},\qquad
 \operatorname{rad}\big(F^2(F^2-1)\big)
       \ll F^{3/2}\operatorname{rad}(F).
\]
Apply classical abc to the coprime positive triple \(1+(F^2-1)=F^2\), with any fixed \(0<\epsilon<1/3\). If \(F\mid n!\), \(\log\operatorname{rad}(F)\le\vartheta(n)=O(n)\), whence
\[
 2\log F\le (1+\epsilon)(\tfrac32\log F+O(n))+O_\epsilon(1).
\]
This forces \(\log F=O_\epsilon(n)\), contradicting the stated \(\log F/n\to\infty\). More generally, for any fixed \(\delta>0\), the same contradiction holds for growing \(F\) satisfying \(\operatorname{rad}(F)\le F^{1/2-\delta}\), by taking \(\epsilon\) sufficiently small.

The input here is the classical abc inequality in the [Mathlib-only statement of Alpöge–Anonymous–Claude](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/further/statements/AbcConjecture.lean), with the [independent verification report by Andrew Sutherland](https://math.mit.edu/~drew/alpoge-anon-claude/further/#abcconjecture). This section is a deduction from that named external input, not a new proof of abc. No human review or priority claim is made.
