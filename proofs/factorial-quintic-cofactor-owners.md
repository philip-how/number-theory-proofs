# Quintic cofactor shapes at actual square owners

*AI-assisted proof note, unconditional.* Fix any quintic \(f\in\mathbb Z[T]\), a nonzero integer \(c\), and \(A>0\). The number of triples \((n,p,Y)\) with \(X\le n\le2X\), prime \(n<p\le X^A\), integral \(Y\), and
\[
 n!+c=p^2 f(Y)
\]
is \(O_{f,c,A,\epsilon}(X^\epsilon)\) for each \(\epsilon>0\). It neither assumes that the actual specialization has full symmetric group nor rules out other cofactor shapes.

## 1. The arithmetic and geometric alternatives

After a fixed affine change, write \(F(W)=K f(Y)\) with \(F\) monic integral and depressed, \(W\) integral, and \(C=Kc\ne0\). The test polynomial is \(F(T)-C/p^2\). For all large \(p\), its single Newton slope gives root valuation \(-2/5\), so a proper factor over \(\mathbb Q_p\) is impossible (its constant coefficient would have nonintegral valuation). The prime \(p\) ramifies in the splitting field. Every good \(q\le X/(\log X)^3\) sees a root of the test polynomial by the factorial equation. The splitting fields have polynomial discriminant bounds by integral scaling and bounded degree.

A transitive subgroup of \(S_5\) either lies in the normalizer of a 5-cycle group or contains \(A_5\). Indeed the number of Sylow-5 subgroups is 1 or 6; if 6, the group contains all 5-cycles, which generate \(A_5\) by simplicity. The normalizer is the group \(H=\operatorname{AGL}_1(\mathbb F_5)\) of order 20, acting by \(i\mapsto u i+v\); the same alternatives apply to the geometric monodromy of \(F(T)-t\), which is transitive. The \(\,S_5,A_5\,\) arithmetic specializations already satisfy the [large-group owner bound](factorial-alternating-symmetric-field-sieve.md). We treat all others.

## 2. Geometric group containing \(A_5\)

Use the affine invariant, with indices in \(\mathbb F_5\),
\[
 W(\alpha)=\sum_{i\in\mathbb F_5}\alpha_i^2
       (\alpha_{i+1}\alpha_{i-1}+\alpha_{i+2}\alpha_{i-2}).
\]
Indeed an affine permutation preserves the unordered pairs symmetric about an index and permutes the two summands. The formal orbit product over the six cosets of \(H\) has coefficients symmetric in the five roots of \(F(T)-t\), hence gives a polynomial \(R(U,t)\) with fixed polynomial coefficients. None of its branches in \(U\) is constant: in the expansion at \(t=\infty\), order the leading fifth roots of unity with exponents \([1,2,0,3,4]\). The ten terms have exponent multiplicities \([6,1,1,1,1]\) modulo 5, so this branch of \(W\) has leading coefficient \(6+\zeta+\zeta^2+\zeta^3+\zeta^4=5\) at order \(t^{4/5}\). All six coset branches are conjugate under \(A_5\), because \(H\) contains the odd permutation \(i\mapsto2i\). This reasoning also applies if some branches coincide as algebraic functions.

In an affine arithmetic specialization, label the roots so that \(H\) contains the actual group, giving a rational value \(w\) of the invariant. It is integral away from \(p\). We show that it is also integral at \(p\), using the depressed condition rather than any separability of \(F\) at \(t=0\).

In a local splitting field containing \(\theta\) with \(\theta^5=C/p^2\) and the fifth roots of unity, each \(\alpha_i/\theta\) is a unit satisfying
\[
 v_p\big((\alpha_i/\theta)^5-1\big)\ge 4/5.
\]
The missing \(T^4\) term makes the lowest valuation possible among the lower terms that of a coefficient times \(\theta^{-2}\). The five distinct roots of unity remain distinct modulo the maximal ideal for \(p\ne5\); thus each normalized root differs from a unique \(\zeta^{j_i}\) by valuation at least \(4/5\), and the five labels \(j_i\) are distinct.

The ambient inertia group fixes \(\zeta\) but has an element sending \(\theta\) to \(\zeta^k\theta\) with \(k\ne0\), because \(\theta\) has nonintegral valuation. The approximation labels then show that this element induces a nontrivial 5-cycle on the roots. In the affine indexing that element is a translation \(i\mapsto i+h\), so \(j_{i+h}=j_i+k\). Hence \(i\mapsto j_i\) is affine. For \(\beta_i=\theta\zeta^{j_i}\) it follows that
\[
 W(\beta)=2\theta^4\sum_i\zeta^{4j_i}=0,\qquad
 v_p(\alpha_i-\beta_i)\ge 2/5.
\]
Every term in \(W(\alpha)-W(\beta)\) contains at least one such difference and at most three factors of valuation \(-2/5\), so its valuation is at least \(-4/5\). Since \(w=W(\alpha)\) is rational, this makes \(w\) \(p\)-integral. All roots are bounded archimedeanly as \(p\to\infty\), regardless of repeated roots at \(t=0\), and \(w\) is an integer. It therefore takes only finitely many values. Each such value gives finitely many \(p\), by the absence of a constant branch of \(R(U,t)\). This bounds the affine arithmetic specializations in the geometric large-group case by a constant depending on \(f,c\).

## 3. Geometric affine group

A polynomial cover of degree 5 has total ramification contribution 4 at infinity, hence total contribution 4 at its finite branch values. In the affine group the indices of nonidentity permutations are 4 (translations), 3 (multipliers of order 4), and 2 (involutions). Thus its geometric finite-branch pattern is either one index 4 or two indices 2. The first case has one totally ramified finite point and gives \(F(T)=T^5+b\) after depressing. In the second, there are two distinct finite critical values \(v_1,v_2\), each fiber with two double roots and a simple root. The equality
\[
 (F-v_1)(F-v_2)=(T^2+sT+B)(F'/5)^2
\]
follows by taking the simple roots as the roots of the quadratic. Comparing the term of degree 9 gives \(s=0\). Differentiation and cancellation of \(F'\) give
\[
 25\bigl(F-(v_1+v_2)/2\bigr)=T F'+(T^2+B)F''.
\]
Comparing coefficients shows \(F(T)=D_5(T,a)+b\), where
\[
 D_5(T,a)=T^5-5aT^3+5a^2T,\qquad a\in\mathbb Q\setminus\{0\}.
\]
For example, if the coefficient of \(T^3\) is \(A_3\), the degree-8 comparison above gives \(B=4A_3/5\), and the differential identity gives degree-2 coefficient 0 and degree-1 coefficient \(A_3^2/5\). This classification uses only the characteristic-zero ramification indices.

If \(F=T^5+b\), the irreducible specialization is a binomial; its normal field contains the fifth roots of unity by taking ratios of roots, and the arithmetic group is \(H\) (it has a factor 5 by transitivity and a cyclotomic quotient of order 4). In \(H\) the unique minimal nontrivial normal subgroup is the translation group. Nonidentity translations are derangements. By [Lemke Oliver–Thorner–Zaman, Theorems 3.10 and 5.6](https://arxiv.org/pdf/2012.14422), outside \(O_\eta(X^\eta)\) normal fields of polynomial discriminant, a class of nonidentity translations has a fixed positive fraction of the primes in the identity quotient fiber, up to their error. The fiber contains the primes \(q\equiv1\bmod5\) outside the bad primes. As the actual factorial test values have roots at all good small primes, no such nonexceptional field can occur. Each exceptional field has only boundedly many ramified primes \(p>X\).

For the Dickson case put \(t=C/p^2-b\), \(\Delta=t^2-4a^5\), and choose \(z\) with \(z^5=(t+\sqrt{\Delta})/2\). Away from finitely many degeneracies the roots are
\[
 z\zeta^i+\frac{a}{z\zeta^i},\qquad i\in\mathbb F_5,
\]
by the identity \(D_5(z+a/z,a)=z^5+(a/z)^5\). A Galois element taking \(\zeta\mapsto\zeta^k\) acts on the root labels by an affine transformation with multiplier \(k\) when it fixes \(\sqrt\Delta\), and \(-k\) when it negates \(\sqrt\Delta\). The arithmetic group is transitive affine and has the translation group as its unique minimal nontrivial normal subgroup, including the cyclic case. The same fiber Chebotarev theorem implies that for nonexceptional fields the identity quotient fiber has \(o(y/\log y)\) good test primes up to every fixed positive power \(y\le X/(\log X)^3\). In particular at \(y=X^{1/2}\), almost no primes in \([y/2,y]\) with \(q\equiv1\bmod5\) can split in the quadratic class of \(\Delta\): if they did, both signs in the multiplier description would give multiplier 1. The larger auxiliary radical field is unramified at these good primes, since the quadratic and cyclotomic fields are unramified there and the fifth-power radicand is a unit away from 5. Excluding the primes dividing the fixed data, \(p\), or the polynomial-height discriminant costs only \(O(\log X)\) primes. Thus the quadratic character is almost always \(-1\) on that fixed progression in the interval.

The distinct-prime-product Dirichlet large-sieve argument from the [cubic field sieve](factorial-cubic-cofactor-field-sieve.md#1-small-primes-force-rare-cubic-splitting-fields-or-rare-quadratic-resolvents) works unchanged in that progression, by its prime number theorem. It gives only polylogarithmically many signed squarefree classes \(D\) for \(\Delta\) outside the exceptional fields. After clearing fixed square denominators, \(D s^2=A_0 p^4+B_0 p^2+C_0\) with fixed integral coefficients and \(B_0^2-4A_0 C_0\ne0\), since before clearing that discriminant is \(16a^5C^2\). If \(A_0\ne0\), complete the square in \(p^2\) to get a quadratic norm equation of fixed nonzero norm. If \(A_0=0\), then \(B_0\ne0\) and completing as \((B_0 p)^2-B_0D s^2=-B_0C_0\) gives the same conclusion. Counting ideals and bounded embeddings up to units, or factoring a fixed product in the split case, gives \(O_{f,c,A}(\log X)\) primes for each \(D\). As before exceptional normal fields supply only boundedly many \(p>X\) because \(p\) ramifies.

Combining the cases gives \(O_{f,c,A,\eta}(X^\eta)\) candidate primes for every \(\eta>0\), absorbing polylogarithmic factors into the exponent. For each label, the [uniform polynomial-factorial count](factorial-polynomial-uniform-count-and-multiplicities.md) applied to \(p^2 f(Y)-c=n!\) gives \(O((\log X)^2)\) pairs \((n,Y)\). This proves the claim.
