# Small polynomial squarefree cores at actual factorial square divisors

*AI-assisted proof note. This restricts an explicit family of actual prime-square owners, including isolated owners, at any prime height. It is not an assertion about arbitrary owners or a solution to Erdős #1102.*

Fix a separable integer polynomial \(F\) of degree at least three. For nonzero values write \(F(u)=a v^2\) with \(a\) signed squarefree and \(v\in\mathbb Z\); write \(\operatorname{sf}(F(u))=|a|\). Then the number of **all integers** \(u\), without a size restriction, with \(F(u)\ne0\) and \(\operatorname{sf}(F(u))\le A\) is
\[
 O_F(A).
 \tag{1}
\]
If \(d_F\) is the proportion of elements of the splitting-field Galois group of \(F\) which fix no root, then for every \(\epsilon>0\) it is also
\[
 O_{F,\epsilon}\!\left(A(\log(2+A))^{-d_F+\epsilon}\right).
 \tag{2}
\]
The genus-one cubic case of (1) is already covered in the [earlier neighboring-kernel note](factorial-neighbor-kernel-isolated-owners.md#cubic-or-cubic-composite-neighboring-norms-global-prime-range). The proof here treats every separable \(F\), including irreducible quartics and all higher degrees, without assuming an elliptic quotient in higher genus.

For a fixed nonzero \(c\), \(X\le n<2X\), and primes \(p>n\) with \(p^2\mid n!+c\), the number of rows admitting such a prime with \(F(p)\ne0\) and \(\operatorname{sf}(F(p))\le A\) is
\[
 O_{c,F,\epsilon}\!\left(X^{2/3} A(\log(2+A))^{-d_F+\epsilon}\right),
 \tag{3}
\]
and \(O_{c,F}(X^{2/3}A)\) without the logarithmic term. In particular the excluded family occupies \(o(X)\) rows for \(A=o(X^{1/3})\). For \(d_F>0\) the logarithmic gain allows \(A=o(X^{1/3}(\log X)^{d_F-\epsilon})\). Every fixed irreducible polynomial here has \(d_F>0\). This does not require a second contact or a bound on \(p\).

At the high scales of the [private-prime gap theorem](factorial-private-gap-high-prime-windows.md), write \(Q=2\log Y/\log X\), \(f=X/Q\), and \(J=\min\{\sqrt f,\log X/(1+\log f)\}\). If the eligible primes are in \(Y\le p\le 2Y\) with \(X^{21/40+\eta}\le Q\le X\), then the per-prime occupancy \(O(f/J)\), instead of \(O(X^{2/3})\), makes \(A=o(QJ)\) sufficient for the same density-zero conclusion in this whole high-prime band. The logarithmic saving in (2) can be applied as well. This extra assertion does not require the high-prime band to be a short interval.

## Counting by the quadratic field

Let \(D\) be the smooth projective hyperelliptic curve with affine equation \(y^2=F(u)\), and \(J_D\) its Jacobian. For signed squarefree \(a\ne0\) put \(K_a=\mathbb Q(\sqrt a)\), with \(K_1=\mathbb Q\). An integer \(u\) in class \(a\) gives a point \((u,v\sqrt a)\) on \(D(K_a)\). The discriminant of \(K_a\) is at most \(4|a|\), and except for the trivial field each class gives a distinct quadratic field. We use [Smith, Theorem 1.1](https://arxiv.org/abs/2207.05143) for the following exponential moment: for any fixed abelian variety \(J/\mathbb Q\) and fixed \(m>0\),
\[
 \sum_{\substack{0<|a|\le A\\a\ {\rm squarefree}}}
 \exp(m\,\operatorname{rank}J(K_a))\ll_{J,m} A.
 \tag{4}
\]
The theorem gives the bound over quadratic fields of bounded absolute discriminant, which applies after replacing the cutoff by \(4A\); the one trivial field adds a constant.

### Genus at least two

The [Dimitrov–Gao–Habegger uniform Mordell theorem](https://annals.math.princeton.edu/2021/194-1/p04) bounds \(\#D(K_a)\) by \(C_g^{1+\operatorname{rank}J_D(K_a)}\) for a constant \(C_g\) depending only on the genus and the degree bound two. Equation (4) therefore proves (1) with no height cutoff when \(\deg F\ge5\). No integrality property of the image on the Jacobian is needed.

### Genus one, including quartics

Let \(E=J_D\) in a fixed integral Weierstrass model over \(\mathbb Q\). Choose an infinity \(O\) on \(D\). It is rational over a fixed field \(L_0=\mathbb Q(\sqrt b)\), of degree at most two: for a cubic take \(b=1\), and for a quartic use the leading coefficient up to its squareclass. The map \(D\to E\), \(P\mapsto[P-O]\), is an isomorphism over \(L_0\). Both affine Weierstrass coordinate functions pulled back along this map have poles only at \(O\), and hence are regular on the smooth affine curve \(y^2=F(u)\). They are thus polynomials in \(u,y\) with coefficients in \(L_0\), modulo the affine equation. Clear their fixed denominators by inverting a fixed finite set of rational primes. As \(u,v\sqrt a\) are algebraic integers, every point counted maps to an \(S\)-integral point of \(E\) over \(L_0K_a\), where \(S\) consists of the infinite places and places above this fixed set. The degree is at most four and \(|S|\) is bounded independently of \(a\).

Enlarge \(S\) by all places above primes dividing the discriminant of the fixed integral model. At every \(w\notin S\) the curve has good reduction and \(x\) is integral, so the canonical local height is zero. Therefore the weighted sum of local heights in \(S\) is the entire canonical height, and in particular is at least one-half of it. [Gross–Silverman, Proposition 9](https://msp.org/pjm/1995/167-2/pjm-v167-n2-p05-p.pdf) bounds the number of such nonzero points by \(O(B^{\operatorname{rank}E(K)})\), uniformly here: the degree, \(|S|\), and the number of places where \(j(E)\) is nonintegral are all bounded, since \(E/\mathbb Q\) is fixed and \([K:\mathbb Q]\le4\). This applies directly to local heights; no global quasi-minimal model over the varying fields is required.

If \(b\ne1\), ranks in \(E(L_0K_a)\) are bounded by the sum of the ranks over \(K_a\) and \(K_{\operatorname{sf}_{\pm}(ab)}\), plus a fixed constant, by decomposing the rational Mordell–Weil space under the two quadratic characters. This also holds when the fields coincide. Here \(\operatorname{sf}_{\pm}\) denotes signed squarefree part. The map \(a\mapsto\operatorname{sf}_{\pm}(ab)\) is injective on signed squarefree \(a\), with magnitude at most \(|b||a|\) after fixing a squarefree representative of \(b\). Cauchy–Schwarz and (4) therefore give the same fixed exponential moment bound for \(\operatorname{rank}E(L_0K_a)\). Applying it to the preceding integral-point bound proves (1) for genus one as well.

## Admissible cores and factorial owners

For every prime \(q\mid a\) in a represented core, \(F\) has a root modulo \(q\) (reduce the actual integer \(u\)). Away from finitely many bad primes, the root-free primes are exactly the Frobenius classes acting without a fixed point. Chebotarev and the upper-bound sieve therefore give
\[
 \#\{a:0<|a|\le A,\ a\ {\rm admissible}\}
 \ll_F A(\log(2+A))^{-d_F}.
\]
Here the usual fixed-field Chebotarev Mertens estimate gives reciprocal-prime sum \(d_F\log\log A+O_F(1)\) for the forbidden primes, and the upper-bound sieve applies to integers avoiding them. For a transitive action on more than one root, the mean number of fixed points is one, while the identity fixes every root; hence some element fixes none.

The proofs of (1) bound the qualifying inputs for each \(a\) by a fixed exponential in a rank whose every fixed exponential moment is \(O_F(A)\). Hölder's inequality with any sufficiently large fixed exponent \(q>1\) therefore bounds the sum over admissible cores by
\[
 O_{F,q}\!\left(A^{1/q}
 \big[A(\log(2+A))^{-d_F}\big]^{1-1/q}\right).
\]
Taking \(q\) large in terms of \(\epsilon\) proves (2). The same proof for a specified set of \(M\) signed cores of magnitude at most \(A\) gives \(O_{F,q}(A^{1/q}M^{1-1/q})\) qualifying inputs.

Finally, for each prime \(p\) and fixed shift, there are \(O_c(X^{2/3})\) ordinary contacts in the dyad with \(p>n\), and hence at most that many square contacts. In the ordered list of rows, a gap \(h\) requires a root of \(\prod_{j=1}^h(T+j)-1\) modulo \(p\), so at most \(h\) gaps of that size can occur, since the physical starts are distinct modulo \(p\). Gaps up to \(X^{1/3}\) contribute \(O(X^{2/3})\), and larger gaps have the same count bound from the total available span. Multiplying this occupancy bound by the global qualifying input count proves (3). The finitely many integer roots \(F(p)=0\) are outside the statement and cannot be physical prime owners in large dyads.
