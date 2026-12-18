# The sharp smooth-core test on polynomial samples

*AI-assisted proof note. This transfers the [Dickman crossing test](dyadic-smooth-core-dickman-integral-test.md) to actual integer and prime parameters of any fixed polynomial. It does not bound unscreened ranks in a fixed shifted power.*

Let \(G\in\mathbb Z[T]\) be fixed and nonconstant. Test whether \(|G(n)|\ne0\) is divisible by any squarefree core \(m>1\) with
\[
                   \log m\ge (\log q)\,U(\log\log q),
                   \qquad q=P^+(m).
\]
Use only primes above a sufficiently large fixed cutoff (in particular above all forced residue primes). The parameter \(n\) may range either over integers or over primes, including a fixed reduced congruence class in the prime case. Let \(r\) be the number of distinct nonconstant irreducible factors of \(G\) over \(\mathbb Q\); on prime parameters omit the factor \(T\) if present. If this gives \(r=0\) on prime parameters, \(G(n)\) is a fixed constant times a power of the parameter prime, and no sufficiently late core can cross the threshold.

For \(r>0\), put \(K_r=rK\) and let \(I_r\) be its Legendre transform; \(K\) is the cumulant in the [original test](dyadic-smooth-core-dickman-integral-test.md). Under the same regularity assumptions on the threshold function (with \(I_r\) in place of \(I\)), the test is
\[
                          \int^\infty e^{-I_r(U(t))}\sqrt{U(t)}\,dt.
\]
When the integral converges the avoiding parameters have positive relative natural density in the specified sample. When it diverges the hit parameters have relative natural density one, even if one discards any fixed initial prime ranges. In particular for
\[
 I_r(U(t))=\log t+\tfrac32\log\log t+b\log\log\log t
\]
the boundary is again \(b=1/2\), with divergence at equality. For irreducible \(G\ne T\), the rate is the same as for ordinary integer sampling, regardless of the degree.

## Independent root law and crossings

Write \(\nu(p)\) for the number of roots of \(G\) modulo \(p\), or \(\nu^*(p)\) for the number of unit roots on prime parameters. Apart from finitely many primes the independent probabilities are \(g(p)=\nu(p)/p\) or \(g(p)=\nu^*(p)/(p-1)\), respectively. Finite patterns have these probabilities exactly in limiting density, by CRT and the prime number theorem in fixed progressions. Let \(t_p=\log\log p\). Fixed-field Chebotarev and the fixed-point average of the Frobenius action on the distinct roots (one orbit per irreducible factor) give
\[
               \sum_{t_p\le t}g(p)=rt+B_G+O_G(e^{-t}).
\]
The same input also gives the simpler bound \(\sum_{p\le y}g(p)\log p\ll_G\log y\). Removing nonunit roots in the prime case removes exactly the orbit of zero when \(T\mid G\), apart from finitely many primes.

Couple the independent prime point process to a Poisson process of rate \(r\) in the short time bins of the original proof. The errors are unchanged up to constants, since \(r\) is fixed and \(g(p)\ll_G1/p\). Stationary exponential shot noise of rate \(r\) is the sum of \(r\) independent copies of the rate-one Dickman variable. Its one-time tail at \(u\) is of order
\[
             \frac{e^{-I_r(u)}}{\lambda\sqrt u},\qquad K_r'(\lambda)=u.
 \tag{1}
\]
For a direct derivation tilt each summand at \(\lambda\), with mean \(w=u/r\). The classical rate-one density estimate shows its tilted density is comparable to \(1/\sqrt w\) on every interval \(|x-w|\le C\sqrt w\) for fixed \(C\), and \(O(1/\sqrt w)\) globally. For \(x\ge w/2\) use the saddle-point prefactor and the tangent-line inequality; for \(2\le x<w/2\) the rate exceeds the tangent by \(\gg w\) since \(I''(v)\asymp1/v\), and for bounded \(x\) the original density is bounded and the tilted exponent costs \(\gg w\). Convolving the \(r\) tilted densities gives global upper bound \(O(1/\sqrt u)\) and comparable lower bound near \(u\), by integrating a box of side a small multiple of \(\sqrt w\). Tilting back and integrating over a length \(1/\lambda\) gives (1) from below, and global upper bound gives (1) from above. At a jump the threshold immediately before crossing is \(u-1\); \(e^\lambda=1+(u/r)\lambda\), so the rate of upcrossings is comparable to \(e^{-I_r(u)}\sqrt u\).

The same first- and second-moment crossing argument in warm independent blocks applies, with \(r\min(v,1)\) for the expected recent contribution and post-level at most \(u+1\). It proves the divergence case in the independent model. Also the selected-pivot probability is bounded by a constant times \(g(q)e^{-I_r(U(t_q))}\sqrt{U(t_q)}\) plus summable, \(g(q)\)-weighted errors, by coupling the recent window and bounding the old part through a fixed exponential moment. Thus the convergent case gives an arbitrarily small upper probability on the independent tail. The finite-CRT union transfer immediately proves density one on the divergent side.

## Transfer of upper bounds to actual polynomial values

Write \(D=\deg G\), \(T=\log\log X\), \(u=U(T)\), and \(z=X^{1/(4u)}\). Ignore the finitely many zeros of \(G\) and omit primes below the fixed starting cutoff. For \(n\le X\) let \(a(y)\) be the product of the selected eligible primes up to \(y\) dividing \(G(n)\), and put \(S(y)=\log a(y)/\log y\).

For any exact pattern of selected primes \(A\) up to \(q\le z\), write \(a=\prod_{p\in A}p\). If \(a\le X^{3/4}\), restrict \(n\) to each root class modulo \(a\), and sieve the resulting progressions by the nonselected root classes at \(p\le q\). Their residue counts are unchanged because the step \(a\) is coprime to every sieving prime. For integer sampling an upper-bound sieve gives \(O_G(X)\) times the independent probability of the exact pattern. The constant is uniform because \(X/a\ge X^{1/4}\), \(q=X^{o(1)}\), and the sieve dimension is bounded by a fixed constant depending on \(D\).

For prime sampling take only the unit root classes modulo \(a\). In addition to the nonselected unit roots, sieve the zero parameter class for primes up to \(X^\delta\) with small fixed \(\delta>0\), and discard parameter primes at most \(X^\delta\) once, globally. At \(p\le q\), \(p\notin A\), the local factor is
\[
             (1-1/p)(1-\nu^*(p)/(p-1)).
\]
At \(p>q\) only the first factor is present. The factors \(1-1/p\) over the primes dividing \(a\) are absent from the sieve, converting each selected factor \(\nu^*(p)/p\) to \(\nu^*(p)/(p-1)\). Thus the upper bound is \(O_G(\pi(X))\) times the independent probability. In a fixed reduced progression the fixed modulus simply joins \(a\), its finite primes are omitted from the test, and the same argument works relative to the progression count. For both parameter samples one can choose a fixed small power of \(X\) as the sieve level, with \(X^\delta\) smaller, so the floor errors on each progression are absorbed uniformly by its length times the sieve product.

If \(a(z)>\sqrt X\), consider the first pivot \(q\le z\) where the product crosses \(\sqrt X\). It has \(\sqrt X<a(q)\le\sqrt X z\le X^{3/4}\) and \(S(q)\ge2u\). In the independent model, conditional on the pivot, the moment of its earlier normalized sum at parameter \(\log u\) is at most \(\exp(O_G(u))\), uniformly over \(q\), by the convexity bound \(e^{\lambda x}-1\le x(e^\lambda-1)\) for \(0\le x\le1\). This gives conditional upper bound \(T^{-2+o(1)}\) for level \(2u\). Summing \(g(q)\) through \(z\) costs \(O_G(T)\). The exact-pattern comparison at the pivot bounds the actual proportion of such large products by \(o(1)\). In the complementary case every small pivot can be bounded by the independent convergent tail, using the exact patterns at the pivot again.

For \(q>z\) any hit requires \(q\le X^{(D+o(1))/u}\), since \(|G(n)|\ll_G X^D\) and \(U(t_q)\ge(1-o(1))u\). Except on \(o(1)\) of the rows, \(S(z)<u/2\): use the same pattern comparison at \(z\) and the elementary independent exponential moment, after removing \(a(z)>\sqrt X\). On the remaining rows a hit at \(q>z\) needs at least \(u/3\) distinct prime divisors in \((z,X^{(D+o(1))/u}]\). Their total sum of independent probabilities is \(O_G(1)\). Pick \(k=\lfloor u/(8D)\rfloor\) of them, whose product is at most \(X^{1/4}\) for large \(X\). For each \(k\)-subset, count its divisibility by CRT and integer floors, or by Brun–Titchmarsh on the unit root classes in the prime case. After normalization the total is \(O_G(C_G^k/k!)=o(1)\). This disposes of all large pivots.

Hence the upper limiting proportion of rows hitting any core after a cutoff tends to zero as the cutoff grows. Finite CRT approximation gives existence of the avoiding density. Restricting the finite head by avoiding all its eligible primes has positive independent probability, since none is forced; Harris with the decreasing tail-avoidance event proves positivity. The proof addresses only the matched smoothness condition, not the full rank sets of actual square witnesses.
