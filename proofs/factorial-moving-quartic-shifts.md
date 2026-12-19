# Sparse factorial equations for every fixed quartic with moving shift

*AI-assisted proof note, unconditional.* Fix a quartic \(P\in\mathbb Z[T]\), \(A>0\), and \(\epsilon>0\). The number of rows \(X\le n\le2X\) with
\[
 P(Z)-V=U n!,\qquad Z,V\in\mathbb Z,\quad |V|\le X^A,\quad U\ne0\text{ rational of height at most }X^A
\]
is \(O_{P,A,\epsilon}(X^\epsilon)\). If the depressed linear coefficient is nonzero, the same bound counts tuples \((n,Z,U,V)\). No Galois group or reducibility assumption is needed.

A fixed affine change reduces to the monic depressed polynomial \(T^4+aT^2+bT-v\), with \(a,b\) fixed and \(v\) of polynomial height. Hereafter \(u\) denotes the rescaled factorial multiplier. If \(b=0\), then
\[
 (2Z^2+a)^2=4u n!+(a^2+4v).
\]
The [moving-square theorem](factorial-moving-multiplier-near-squares.md) gives \(O_{P,A}((\log X)^2)\) rows. A zero residual is excluded by choosing a prime in \((n/2,n]\) not dividing the polynomial-height multiplier, and negative \(u\) is impossible for large \(X\) in this even-power equation. Henceforth \(b\ne0\).

## 1. Local roots, Galois fields and the cubic resolvent

Every prime \(q\le y=X/(\log X)^3\) sees a root, since \(v_q(n!)\) outweighs the polynomial-height denominator of \(u\). Denote the quartic discriminant by \(\Delta(v)\); its finitely many zeros cause only \(O((\log X)^2)\) pairs per fixed \(v\) by the [uniform polynomial-factorial count](factorial-polynomial-uniform-count-and-multiplicities.md). Otherwise \(\Delta(v)\) and all field discriminants below have polynomial height or size. Ignoring their prime divisors costs only \(O(\log X)\) primes, or \(O(\log\log X)\) in harmonic prime weight \(\log q/q\).

Use the resolvent cubic, shifted to the variable \(w\):
\[
 w^3+2a w^2+(a^2+4v)w-b^2.
\]
It describes the action on the three pairings of the quartic roots; the kernel of the pairing action in \(S_4\) is the normal Klein four group \(V_4\). If the resolvent has a rational root, it is an integer divisor of \(b^2\), and its equation determines \(v\); thus only finitely many such \(v\) occur. If it is irreducible and a root generates a fixed cubic field \(F\), the root is an algebraic integer of norm \(b^2\) in \(F\). There are \(O_b(1)\) possible ideals of that norm. Each has \(O_{a,b,A}((\log X)^2)\) bounded-height generators, uniformly in \(F\): all embeddings are polynomially bounded above and below by the fixed nonzero norm, and the unit logarithms lie in dimension at most two with a uniform positive separation. The latter follows from finiteness of algebraic integers of bounded degree and bounded height, applied to units with all logarithms bounded. Thus only polylogarithmically many \(v\) correspond to a fixed cubic resolvent field, since its nonzero root determines \(v\).

We use the same fiber Chebotarev theorem of [Lemke Oliver–Thorner–Zaman, Theorem 3.10](https://arxiv.org/pdf/2012.14422) as in the [cubic field sieve](factorial-cubic-cofactor-field-sieve.md). For the groups used below, the displayed minimal normal subgroup is unique and solvable, so their Theorem 5.6 applies. With field discriminants \(\le X^C\), the exceptional normal fields for each fixed group number \(O_\eta(X^\eta)\) for every \(\eta>0\). For a nonexceptional field the conjugacy classes inside a quotient fiber have their predicted relative prime counts, with error \(O(t\exp(-c\sqrt{\log t}))\) uniformly for \(X^\delta\le t\le y\) for any fixed \(\delta>0\). We call a field exceptional only for this specific estimate. For exceptional top quartic fields, the [fixed-field constant-shift count](factorial-alternating-symmetric-field-sieve.md#2-a-fixed-field-has-few-roots-of-constant-term-shifts) bounds the number of \(v\) in each field by \(X^{o(1)}\). For exceptional normal cubic resolvent fields, the norm argument above gives a polylogarithmic bound.

## 2. Irreducible quartics

If the quartic is irreducible, the only transitive groups other than \(S_4,A_4\) are \(D_4,C_4,V_4\). They have a fixed pairing (for \(D_4,C_4\) use the opposite-vertex pairing; \(V_4\) fixes all pairings), so the resolvent has a rational root and only finitely many \(v\) occur. This leaves the following two cases.

* **\(S_4\).** Take \(N=V_4\), so the quotient is \(S_3\). A double transposition and a 4-cycle are derangements and project respectively to identity and a transposition. They are absent up to \(y\) apart from the bad primes. If the top quartic normal field is nonexceptional, fiber Chebotarev forces the identity and transposition quotient-prime counts up to \(y\) to be \(o(y/\log y)\). If the normal \(S_3\) quotient field were also nonexceptional, apply fiber Chebotarev there with \(N=A_3\): its identity class counts \(1/3\) of the even fiber up to the error. Thus both the even fiber and the odd fiber (the transpositions) would have \(o(y/\log y)\) primes, impossible by the prime number theorem. Hence the top field or its resolvent normal field is exceptional.
* **\(A_4\).** Again \(N=V_4\), now with cyclic cubic quotient. A double transposition is a derangement projecting to identity. If the top field is nonexceptional, the quotient identity class has \(o(y/\log y)\) primes. A nonexceptional cyclic cubic quotient, with \(N=G=C_3\), has asymptotic \(1/3\) of all primes in that class, contradiction. Again one of the two fields is exceptional.

This proves the required sparse set of irreducible shifts.

## 3. Reducible quartics

If the quartic factors into two monic integral quadratics, write
\[
 (T^2+kT+\ell)(T^2-kT+m).
\]
Then \(k(m-\ell)=b\) and \(\ell+m=a+k^2\), so only finitely many \(v=-\ell m\) are possible. This includes any quartic with at least two rational roots. The remaining reducible case has one integer root \(t\) and an irreducible cubic factor \(H_t\). The pairing action restricted to the subgroup fixing \(t\) agrees with its action on the other three roots, so the resolvent cubic generates the same cubic field up to isomorphism. Its exceptional normal fields are already controlled by the fixed-norm resolvent argument.

At a prime \(q\le y\) where \(H_t\) is irreducible modulo \(q\), the entire valuation of \(u n!\) is in \(Z-t\). Root sizes give \(\log|Z-t|\le(1/4+o(1))n\log n\). From \(v_q(n!)\ge n/q-1\) and the total logarithmic denominator loss \(O(\log X)\), the harmonic mass of such primes satisfies
\[
 \sum_{\substack{q\le y\\{\rm Frob}_q\text{ a 3-cycle}}} \frac{\log q}{q}
 \le(1/4+o(1))\log X .
\]
Take a fixed cutoff \(X^{1/16}\). If the cubic is cyclic and nonexceptional, the mass of its two nontrivial classes up to \(y\) above the cutoff is \((\frac23\cdot\frac{15}{16}+o(1))\log X\), a contradiction. If it has group \(S_3\) and is nonexceptional, fiber Chebotarev and partial summation give that the 3-cycle mass above the cutoff is \(2/3\) of the split mass in its quadratic resolvent, up to \(o(\log X)\). Thus the split mass there is at most \((3/8+o(1))\log X\), and the signed character mass is at most \((-3/16+o(1))\log X\). The signed squarefree discriminant class \(D\) of this cubic equals that of the quartic because the resultant with the linear factor contributes a square.

Only polylogarithmically many \(D\) can have this negative bias. Partition the test range into \(O(\log X)\) bins of fixed ratio \(1+\delta\) for small \(\delta>0\). One full bin has weighted mean bounded away from zero on the negative side, and its unweighted mean is likewise negative by taking \(\delta\) sufficiently small (the individual weights differ by a factor \(1+O(\delta)\)). For a bin at scale \(z\ge X^{1/16}\), use the indicator of products of \(k\) distinct primes in the bin. Its cardinality \(M\asymp_{\delta,k} z^k/(\log X)^k\), and the character sum over it differs from \(M\) times the \(k\)-th power of the unweighted mean by \(O_k(M/\pi)\), where \(\pi\) is the number of bin primes. This follows by comparing distinct and unrestricted ordered tuples. Thus each candidate contributes \(\gg M^2\) to the quadratic moment. The classical Dirichlet large sieve bounds the moment by \(O((z^k+Q^2)M)\) for polynomial conductor cap \(Q\). Choose a fixed \(k\) with \(z^k\ge Q^2\) throughout the range. The bound per bin is polylogarithmic, and so is the total.

It remains to count \(v\) for one such class \(D\). If the discriminant cubic \(\Delta(v)\) is nonsingular, the equation \(\Delta(v)=D s^2\) is a quadratic twist of a fixed elliptic curve. The bounded-height counting lemma in Section 4 gives \(X^{o(1)}\) possibilities uniformly. If the discriminant has a repeated root, the quartic either has a repeated critical point or two distinct critical points of equal critical value. In the latter case it has a fiber \((T-r)^2(T-s)^2\); the depressed condition gives \(r+s=0\) and \(b=0\), excluded. In the former case its double critical point \(r\ne0\) is rational, with \(a=-6r^2,\ b=8r^3\); the other critical point is \(-2r\). The discriminant of the fiber is
\[
 -256(v-P(r))^2(v-P(-2r))
\]
for the depressed nonconstant quartic \(P\). For the rational-root shifts \(v=P(t)\) under consideration,
\[
 P(t)-P(-2r)=(t+2r)^2\bigl((t-2r)^2+2r^2\bigr).
\]
After clearing fixed denominators, the condition on the square class becomes a quadratic norm equation of fixed nonzero norm, with \(t\) of polynomial height. It gives \(O_{P,A}(\log X)\) solutions uniformly in \(D\) by the same ideal-and-unit argument as in the [cubic sieve](factorial-cubic-cofactor-field-sieve.md). The split case is a product of two integral factors of fixed nonzero product. This completes the reducible shift count. In all cases the fixed-\(v\) polynomial-factorial bound converts the \(X^{o(1)}\)-type counts, or counts \(O_\eta(X^\eta)\) for arbitrary \(\eta>0\), into the stated result.

## 4. Bounded-height points on twists of one fixed cubic

Let \(g\) be a fixed nonsingular cubic over \(\mathbb Q\). For signed squarefree \(D\) of polynomial height in \(X\), the number of rational \(x\) of polynomial height with \(g(x)=D s^2\), \(s\in\mathbb Q\), is \(X^{o(1)}\) uniformly in \(D\). Work on the fixed elliptic curve \(E:Y^2=g(x)\) over \(\mathbb Q(\sqrt D)\). The points in question are anti-invariant under the quadratic involution, hence form the rational points of the \(D\)-twist (for \(D=1\) use \(E\) directly). Their canonical heights are \(O(\log X)\) by the height comparison on the **fixed** curve. If \(g(x)\ne0\), then \(D\) divides the product of its reduced numerator and denominator, so
\[
 \log|D|\le 2h(g(x))\le 6h(x)+O_E(1).
\]
Consequently every nontorsion point in the twist subgroup, and every nontorsion difference, has canonical height \(\gg_E\log(2+|D|)\). For the finitely many small \(D\) this follows from the positive minimum on each Mordell–Weil lattice instead. Torsion on the fixed \(E\) of degree at most two is uniformly finite by height comparison and Northcott.

The rank is \(O_E(1+\omega(D))\). Over the fixed full 2-torsion field, the twist has full rational 2-torsion and the usual Kummer descent puts its group modulo 2 into two copies of the square-class group unramified outside the places over \(2D\) and a fixed set of bad primes. Good reduction away from 2 gives the local unramified assertion (multiplication by 2 is étale on the good reduction model, and division points lift over the maximal unramified extension). The dimension of the resulting square-class space is bounded by the rank of the \(S\)-units plus the fixed class group 2-rank, hence \(O_E(1+\omega(D))\). The rational rank is no larger than this.

Pack the canonical-height lattice points of radius \(O(\sqrt{\log X})\) with separation \(\gg_E\sqrt{\log(2+|D|)}\). With \(L=\log X\), \(s_0=\log(2+|D|)\), the logarithm of the packing bound is
\[
 O_E\!\left((1+s_0/\log(2+s_0))\log(1+C\sqrt{L/s_0})\right).
\]
It is \(o(L)\) uniformly for \(s_0=O(L)\): split at \(s_0=\sqrt L\), and above that use the boundedness of \(u\log(1+C/\sqrt u)\) for bounded positive \(u=s_0/L\). This proves the lemma. It concerns bounded-height rational points, not a uniform bound on all integral points of every twist.
