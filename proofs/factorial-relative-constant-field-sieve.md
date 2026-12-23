# Relative constant-field obstructions for genuine factorial graphs

*AI-assisted partial result. This applies to fixed non-tautological polynomial graphs of actual factorial owners, and does not assert that arbitrary owners obey such a graph.*

Let \(A(T,X,Y)\in\mathbb Z[T,X,Y]\) be irreducible over \(\mathbb Q\), of positive \(X\)- and \(Y\)-degree. Consider integer triples
\[
                         A(n,n!,y)=0,\qquad n\to\infty.
\tag{1}
\]
This includes genuine exterior owners \(y=p\) of \(n!+c\), or actual cofactors \(y=(n!+c)/p^h\), when a fixed graph has been prescribed, but this first result needs neither primality nor square depth.

Put \(K=\mathbb Q(X)\), \(L=K(T)[Y]/(A)\), and let \(E\) be the relative algebraic closure of \(K\) in \(L\). Then \(E/K\) is finite. We prove:

1. If (1) has unbounded rows, the smooth projective curve \(D/\mathbb Q\) with function field \(E\) is rational, and the nonconstant function \(x=X\) has exactly one rational pole. In particular positive genus, extra constants, or two or more geometric poles each exclude (1) for all sufficiently large rows. The two-real-quadratic-pole case is fully excluded by the fixed-prime logarithmic-form argument in the final section; the elementary orbit result below is a separate direct proof in its narrower scope.
2. Every conjugacy class in the Galois group of the finite splitting field of the geometric points of \(x^{-1}(0)\) must fix at least one **unramified** point of that fibre. A conjugacy class fixing only ramified points, even if it fixes multiple points, already excludes all sufficiently large rows.
3. In the one-pole case write \(x=f(z)\) in a rational coordinate with its pole at infinity. Up to a fixed denominator scaling \(z\) takes integer values. The fixed irreducible factors of the resulting integral polynomial \(P(Z)\), of degrees \(d_i\) and multiplicities \(e_i\), must satisfy
\[
       \delta_S\le \frac{\sum_{i\in S}e_i d_i}{\deg P}
\tag{2}
\]
for every subset \(S\), where \(\delta_S\) is the arithmetic Galois fraction fixing no root of any factor outside \(S\). This is deterministic, not an almost-all-\(n\) estimate.
4. In the real-quadratic two-pole case, write \(x=f(z)\) for a Laurent polynomial over that quadratic field, with nonzero extreme coefficients at both ends. The actual values \(z\) lie in a fixed finite union of unit orbits \(\alpha\mathcal O_{K_0}^\times\). Any such orbit containing a zero of \(f\) gives only finitely many factorial rows. In particular if, in this coordinate, the intermediate coefficients are algebraic integers with both extremes units, and \(f\) has a zero in the quadratic field, (1) has only finitely many rows. (Every actual \(z\) and every such zero is then a unit.)

A proof of the last assertion uses an elementary primitive ideal divisor argument, and is stronger than the generic Siegel conclusion in the quadratic-pole case.

## Relative normalization and integral specialization

The extension \(L/K(T)\) is finite by irreducibility (Gauss), and the relative constant field \(E\) is finite over \(K\). Let \(B\) be the normalization of \(\mathbb Q[X]\) in \(E\); it is finite over \(\mathbb Q[X]\). Choose a finite list of algebra generators of \(B\), express them in the power basis of \(Y\) over \(\mathbb Q(T,X)\), and clear all finitely many denominator polynomials needed for the defining identities (including the leading \(Y\)-coefficient of \(A\)). Every nonzero polynomial in \(T,X\) is nonzero at \((n,n!)\) for all sufficiently large \(n\), since the largest \(X\)-degree with nonzero polynomial coefficient dominates the lower degrees. Thus evaluation at \((n,n!,y)\) gives a well-defined homomorphism \(B\to\mathbb Q\), with \(X\mapsto n!\).

Every generator satisfies a monic equation over \(\mathbb Q[X]\), so after inverting a fixed finite set \(S_0\) of scalar denominator primes, its actual value is integral over \(\mathbb Z[S_0^{-1}]\), hence lies in that ring. We obtain distinct \(S_0\)-integral rational points on the fixed smooth affine normalization \(D^\circ=\operatorname{Spec} B\). Any nontrivial algebraic constants over \(\mathbb Q\) belong to \(B\) and could not map into \(\mathbb Q\), so the presence of such points forces \(D^\circ\) geometrically integral. Its smooth projective completion \(D\) has punctures precisely the geometric points above infinity under \(x=X\). By Siegel's theorem on integral points in its \(S\)-integral form (see Corvaja and Zannier, [*On integral points on surfaces*, Annals 160 (2004)](https://annals.math.princeton.edu/2004/160-2/p09), statement of Siegel), an infinite set requires genus zero and at most two punctures. The actual rational points make the projective genus-zero curve isomorphic to \(\mathbb P^1_{\mathbb Q}\). One geometric pole is rational; two are either both rational or a single conjugate pair of degree two. We treat the two-pole case below, including the stronger exclusion for the rational and imaginary-quadratic cases.

## Exact unramified zero-fibre obstruction

Over a finite Galois number field \(M\), all the geometric zeros of \(x\) are rational and distinct as points; write
\[
                        \operatorname{div}_0(x)=\sum_P e_P P.
\]
Choose good integral models of \(D\), the function \(x:D\to\mathbb P^1\), and these disjoint point sections over the integers of \(M\) with finitely many primes inverted. Smoothness, disjointness, and zero-divisor multiplicities are preserved outside a fixed finite bad set: in a regular local coordinate \(t\) at each section, \(x=t^{e_P}u\) with \(u\) a unit. This follows by spreading the finite set of local equations and inverses that exhibit the horizontal divisor equality in characteristic zero, then removing the finitely many primes of bad reduction (the finite morphism also extends there).

Let \(\ell\) be a good rational prime, unramified in \(M\), and choose a place of \(M\) above it, whose Frobenius acts by \(g\) on the zero-fibre points. If \(v_\ell(n!)=1\), the rational point of \(D\) associated to (1) extends to a section at \(\ell\) by properness and reduces to an \(\mathbb F_\ell\)-point of \(x^{-1}(0)\), since \(x=n!\). Its unique geometric zero-fibre section \(P\) reducing to that point is fixed by \(g\), as distinct sections do not meet after reduction. Over the unramified local extension, the multiplicity identity gives
\[
                         1=v_\ell(n!)=e_P v(t).
\]
The normalized valuation \(v\) still has integer value group; hence \(e_P=1\).

If some Galois conjugacy class fixes no zero with \(e_P=1\), fixed-field Chebotarev's prime number theorem supplies such a good rational prime in \((n/2,n]\) for every sufficiently large \(n\). Its factorial valuation is exactly one, contradicting the preceding observation. This proves assertion 2. The same argument with any fixed \(m\ge1\) and \(\ell\in(n/(m+1),n/m]\) forces a fixed zero whose multiplicity divides \(m\); the \(m=1\) condition is already strongest among these tests. The crucial distinction from a mere root condition is that a ramified root does not support factorial valuation one.

## One rational pole: polynomial and fixed-field mass allocation

With a rational coordinate \(z\) having its pole at the single removed point, \(x=f(z)\) is a nonconstant polynomial over \(\mathbb Q\). The function \(z\) is regular on \(D^\circ\), hence belongs to \(B\), and we can include it in the finite evaluation list. Actual \(z\)'s are in \(\mathbb Z[S_0^{-1}]\). At any fixed \(\ell\in S_0\), if \(v_\ell(z)\) is sufficiently negative, the leading term of the fixed polynomial \(f(z)\) has strictly smaller valuation than every other term and this minimum is negative, contradicting \(x=n!\in\mathbb Z\). Thus the negative valuations of \(z\) are bounded uniformly and some fixed integer \(D_0\) satisfies \(Z=D_0z\in\mathbb Z\). Clearing scalar denominators gives a fixed polynomial \(P(Z)=b n!\) for a fixed nonzero integer \(b\).

Factor \(P=q\prod_i P_i^{e_i}\) with fixed distinct nonconstant primitive irreducible integral factors, \(q\ne0\). Away from finitely many primes of content, discriminants, and pairwise resultants, each prime divisor of \(P(Z)\) divides exactly one factor. For any subset \(S\), let \(\mathcal P_S\) be the good primes whose arithmetic Frobenius fixes only roots in factors in \(S\) (or no roots at all). Its Chebotarev density is \(\delta_S\). At every \(\ell\le n\) in this set, \(\ell\mid n!\), so the entire factorial valuation must lie in the product \(\prod_{i\in S}P_i(Z)^{e_i}\). By the prime number theorem for fixed Chebotarev classes and partial summation,
\[
 \sum_{\substack{\ell\le n\\\ell\in\mathcal P_S}}
                   v_\ell(n!)\log\ell
   =(\delta_S+o(1)) n\log n .
\]
Indeed \(v_\ell(n!)=n/\ell+O(1+n/\ell^2)\), and the sum of the error weighted by \(\log\ell\) is \(O(n)\). At the same time \(|Z|\to\infty\), \(\log|Z|=(1/\deg P)\log(n!)+O(1)\), and the log height of the factor product is \((\sum_{i\in S}e_i d_i)\log|Z|+O(1)\). This proves (2), with no exceptional rows necessary. For example a cyclic irreducible cubic times a linear factor has a permanent rational root, so assertion 2 alone does not fail, but the subset consisting of that linear factor gives \(\delta_S=2/3\) and capacity \(1/4\), excluding all sufficiently large factorial rows. A power \(x=a(z-b)^d\), \(d>1\), fails the unramified condition directly.

## Two poles: bounded valuations and quadratic unit orbits

If the two poles are rational, choose a rational coordinate \(z\) with zero and pole at them. Then \(x=f(z)=\sum_{j=-a}^b c_j z^j\) with \(a,b>0\) and \(c_{-a}c_b\ne0\). At every finite prime, \(v_\ell(x)\ge0\) bounds both positive and negative valuations of \(z\): sufficiently positive valuation makes the trailing term uniquely minimal and negative, and sufficiently negative valuation makes the leading term uniquely minimal and negative. Outside primes dividing scalar denominators and the extreme coefficients, any nonzero valuation of \(z\) already does so. Thus \(z\) is a rational number with bounded valuations supported on finitely many primes; there are only finitely many such \(z\).

If the two poles are conjugate, let \(K_0\) be their quadratic field, choose a \(K_0\)-rational coordinate \(z\) sending them to zero and infinity, and write \(x=f(z)\) as a Laurent polynomial over \(K_0\). The same argument, now at every prime ideal of \(K_0\) (normalized discrete valuations), bounds all the ideal valuations of \(z\) by fixed constants and makes them zero outside finitely many prime ideals. Each actual rational point of \(D\) has \(z\in K_0\). Hence there are finitely many possible principal fractional ideals \((z)\); on each choose a representative \(\alpha\in K_0^\times\) with that ideal. All such \(z\) lie in \(\alpha\mathcal O_{K_0}^\times\). If \(K_0\) is imaginary quadratic its unit group is finite, so again only finitely many points. This finishes assertion 1. If real quadratic, choose a fundamental unit \(\epsilon>1\) in one real embedding. Each orbit takes the form \(z=\pm\alpha\epsilon^j\), \(j\in\mathbb Z\). The two extreme exponents of \(f\) are nonzero and of opposite signs, so along unbounded factorial rows \(|j|\asymp n\log n\), with constants depending on the fixed orbit and function.

## An elementary primitive unit-divisor lemma

For a fixed real quadratic unit \(\epsilon>1\), every sufficiently large integer \(m\) has a prime ideal \(\mathfrak p\) of the quadratic field at which \(\epsilon\) has exact residue-field multiplicative order \(m\). Furthermore the underlying rational prime \(q\) satisfies \(q\ge m/2-1\).

Here is a direct proof in this special case. Consider the algebraic integer \(\Phi_m(\epsilon)\). The norm has logarithm
\[
              \log|N\Phi_m(\epsilon)|=\varphi(m)\log\epsilon+O_\epsilon(1).
\]
In the first embedding use the product formula \(\Phi_m(\epsilon)=\epsilon^{\varphi(m)}\prod_{d\mid m}(1-\epsilon^{-d})^{\mu(m/d)}\); the sum of absolute log corrections over all positive integers \(d\) converges. In the other embedding \(|\epsilon'|=\epsilon^{-1}<1\) and the analogous product gives a bounded absolute log (for \(m>1\)). In particular the norm grows faster than any fixed power of \(m\).

Suppose a prime ideal \(\mathfrak p\) over rational \(q\) divides \(\Phi_m(\epsilon)\), and let \(t\) be the exact residue order of \(\epsilon\). Necessarily \(t\mid m\) and \(q\nmid t\). The valuation of \(\Phi_m(\epsilon)\) is obtained by Möbius inversion of \(v_{\mathfrak p}(\epsilon^d-1)\), zero unless \(t\mid d\). For \(d=tu\) and \(q\nmid u\), the latter valuation equals \(v_{\mathfrak p}(\epsilon^t-1)\), since \((a^u-1)/(a-1)\equiv u\bmod\mathfrak p\). More generally it depends only on \(v_q(u)\). Möbius inversion therefore vanishes for \(m/t>1\) unless \(m/t=q^k\): every prime other than \(q\) dividing \(m/t\) cancels in the sum. For \(m/t=q^k\) the valuation is
\[
  v_{\mathfrak p}(\epsilon^{tq^k}-1)
       -v_{\mathfrak p}(\epsilon^{tq^{k-1}}-1).
\]
For an unramified odd \(q\), the binomial expansion makes this difference exactly one (if \(v(a-1)\ge1\), the term \(q(a-1)\) has uniquely lowest valuation). For the finitely many ideals over ramified primes and over 2, these differences are bounded by fixed constants: for \(a=\epsilon^{tq^{k-1}}\), repeated raising to \(q\) increases the positive integral valuation of \(a-1\) at least one each time; once it exceeds \(v_{\mathfrak p}(q)/(q-1)\), the same binomial argument gives difference exactly \(v_{\mathfrak p}(q)\). The finitely many initial differences are fixed since \(t\) is fixed at each of these ideals.

It follows that if all prime ideal divisors of \(\Phi_m(\epsilon)\) were nonprimitive, its absolute norm would be at most \(C_\epsilon\prod_{q\mid m}q^2\le C_\epsilon m^2\) (the sum of residue degrees over unramified ideals is two). The norm lower bound, with \(\varphi(m)\gg \sqrt m\), contradicts this for large \(m\). Thus a primitive ideal of order \(m\) exists. It lies over an unramified rational \(q\) for large \(m\), as all residue groups at the ramified primes are fixed. At a split prime the order divides \(q-1\). At an inert prime, Frobenius sends the unit to its conjugate, so \(\epsilon^{q+1}=N(\epsilon)=\pm1\) in the residue field; its order divides \(2(q+1)\). This proves the claimed lower bound for \(q\).

## Exclusion of unit orbits containing zeros

Suppose a unit orbit \(\alpha\mathcal O_{K_0}^{\times}\) contains a zero \(z_0\) of \(f\). For actual \(z\) in that orbit, write \(z/z_0=\pm\epsilon^j\), and \(|j|\asymp n\log n\). The Laurent polynomial has the factor \(z-z_0\) after multiplying by a monomial; its coefficients and the fixed \(z_0\) are integral outside a finite set of prime ideals, which may be ignored. If \(z/z_0=\epsilon^j\), choose a primitive ideal for \(m=|j|\) as above; if it is \(-\epsilon^j\), choose a primitive ideal for \(m=2|j|\), so the image of \(\epsilon^j\) equals \(-1\) in odd residue characteristic. In either case \(z-z_0\) vanishes at the chosen ideal, and \(z,z_0\) are units there (their fractional ideals are fixed). Hence \(f(z)=n!\) is divisible by the underlying rational prime \(q\). But \(q\ge m/2-1\gg n\log n>n\), contradiction. This proves orbit exclusion for every orbit containing any zero of \(f\). In the unit-coefficient example of assertion 4 all actual \(z\)'s are units because a nonzero finite valuation would give a uniquely minimal negative extreme term. Any zero of \(f\) in \(K_0^\times\) is also a unit, by the same argument (a polynomial sum equal to zero cannot have a uniquely minimal term). Thus the unique unit orbit contains a zero, and there are only finitely many factorial rows.

The result applies to relative constants of a genuinely prescribed graph, not to arbitrary exterior prime squares. This elementary part does not exclude every real-quadratic orbit; the following logarithmic-form argument removes that restriction. No proof that every actual owner has a fixed polynomial graph or that residual regular components are impossible is claimed.


## Complete exclusion of two real-quadratic poles via a fixed-prime logarithmic form

In fact the preceding orbit criterion is not needed if we use Yu's theorem on \(p\)-adic logarithmic forms. All of the real-quadratic two-pole orbits are excluded unconditionally. This strengthens assertion 1 to exactly one rational pole.

Retain \(z=\pm\alpha\epsilon^j\) in one of the finitely many orbits above, with \(|j|\asymp n\log n\). Over a fixed splitting field factor the Laurent polynomial as
\[
                 f(Z)=C Z^{-a}\prod_{i=1}^r(Z-\beta_i)^{m_i},
 \qquad \beta_i\ne0 .
\]
Adjoin \(i=\sqrt{-1}\) to this fixed field so that condition (1.2) in Kunrui Yu, [*p-adic logarithmic forms and group varieties II*, Acta Arithmetica 89.4 (1999), Theorem 1](https://matwbn.icm.edu.pl/ksiazki/aa/aa89/aa8944.pdf), is satisfied at any odd rational prime. Fix any odd rational prime \(q\) outside the finite support of the ideals of \(C,\alpha,\beta_i\) for all these finitely many prescribed constants, and any prime ideal \(\mathfrak q\) over it in this fixed field. All these algebraic numbers, and the unit \(\epsilon\), are local units there.

At an actual row, \(f(z)=n!\ne0\), hence every expression
\[
                         \epsilon^j(\pm\alpha/\beta_i)-1
\]
is nonzero. Theorem 1 of Yu, with two fixed algebraic local units, integer exponents \(j,1\), and \(B=\max(3,|j|)\), gives
\[
                   v_{\mathfrak q}(z-\beta_i)
                   \ll_{f,\alpha,\epsilon,\mathfrak q}\log(3+|j|).
\]
The theorem permits negative integer exponents and does not require multiplicative independence for this bound. The finitely many constants can be maximized over both signs, factors and orbits. Since \(C\) and \(z\) are local units, the exact factorization implies
\[
                   v_{\mathfrak q}(n!)=v_{\mathfrak q}(f(z))
                              \ll\log(3+|j|)=O(\log n).
\]
On the other hand, \(v_{\mathfrak q}(n!)=e_{\mathfrak q}v_q(n!)\) grows at least linearly in \(n\), already from the multiples of \(q\) in the factorial. This is a contradiction for all sufficiently large \(n\).

Consequently any relative constant field arising from infinitely many actual rows of (1) must be \(\mathbb Q(z)\) with \(X=f(z)\) a polynomial, and the one-pole restrictions above hold. This does not exclude every polynomial: for example \(f(z)=z^2-1\) leads to the distinct Brocard equation, and has no immediate unramified-fibre or capacity violation. Nor does it exclude a residual regular graph or establish any unrestricted squarefreeness conclusion.


## Power-saving exclusion of every nontrivial relative constant extension

The one-pole reduction gives a useful uniform-in-rows corollary even when the particular polynomial-factorial equation remains unsolved. If the relative constant field \(E\) is a proper extension of \(\mathbb Q(X)\), then there exists a constant depending on the fixed graph \(A\) such that
\[
     \#\{N\le n<2N:\text{there is an integer }y
                          \text{ with }A(n,n!,y)=0\}
                      \ll_A N^{33/34}.                     \tag{3}
\]
If the set of rows is finite, this is immediate. Otherwise the preceding results show that \(E=\mathbb Q(z)\) and \(X=f(z)\) for a polynomial of degree \([E:\mathbb Q(X)]\ge2\). Section 3 gives a fixed integer-scaling \(Z=D_0z\in\mathbb Z\) and fixed \(s\in\mathbb Z\setminus\{0\}\), \(P\in\mathbb Z[Z]\) of the same degree, with \(P(Z)=s\,n!\) at every sufficiently large actual row. Apply Bui, Pratt and Zaharescu, [*Power savings for counting solutions to polynomial-factorial equations*, Advances in Mathematics 422 (2023), 109021, Theorem 1.1](https://arxiv.org/abs/2204.08423), which bounds the number of such integer rows in a dyad by \(O_{P,s}(N^{33/34})\). This proves (3).

It follows that any fixed finite collection of graphs with nontrivial relative constants covers only a summable-reciprocal set of factorial rows, regardless of the integer heights of the graph values, combining dyads. This also applies to actual cofactor graphs. Any fixed-graph cofinite covering argument for genuine factorial square owners would therefore have to rely on geometrically regular residual graphs (\(E=\mathbb Q(X)\)), not the nontrivial relative constant-field cases. An unrestricted square-owner relation is still not forced into a fixed graph.


## Further exclusion of rational owner graphs and rank-only factors

For actual exterior prime-square owners the remaining regular class can be narrowed further. If a fixed irreducible graph of positive \(X\)-degree has geometric \(Y\)-degree one after the relative constant extension, the nontrivial-\(E\) case is already (3). When \(E=\mathbb Q(X)\), geometric degree one is just ordinary \(Y\)-degree one by regularity: the minimal polynomial over \(E(T)\) remains irreducible over \(\overline E(T)\). Thus the graph writes
\[
                 p=F(n,n!)/G(n,n!)
\]
for coprime \(F,G\in\mathbb Z[T,X]\) over \(\mathbb Q[T,X]\), outside finitely many denominator exceptions. The actual prime square \(p^2\mid n!+c\) forces \(p\mid F(n,n!)\). If \(F(T,-c)\) is not the zero polynomial, then \(p\mid F(n,-c)\) by reduction modulo \(p\), and for large \(n\) this gives \(p\le n^{O(1)}\). If \(F(T,-c)\equiv0\), then \(X+c\) divides \(F(T,X)\), so \(p^2\mid F(n,n!)\) and the equality \(F(n,n!)=pG(n,n!)\) forces \(p\mid G(n,n!)\). Coprimality gives \(G(T,-c)\not\equiv0\), giving the same polynomial prime bound. The largest \(X\)-degree in the original fixed graph then dominates at \(n!\) unless every evaluated coefficient in \(\mathbb Z[T,Y]\) is zero. Since the graph is irreducible of positive \(X\)-degree, the common zero locus of those coefficients is finite, as in the [exact-fibre argument](factorial-special-fiber-derangement-sieve.md). Consequently a genuinely factorial-dependent rational owner graph has only finitely many actual rows.

Factors independent of \(X\) also cannot furnish a positive proportion of all rows. If \(A(T,Y)\) is irreducible and \(\deg_Y A\ge2\), its arithmetic splitting group over \(\mathbb Q(T)\) is transitive and has a derangement. The finite-field Chebotarev specialization and CRT sieve exactly as in the [zero-fibre graph sieve](factorial-special-fiber-derangement-sieve.md), now applied directly to \(A(T,Y)\), give a summable-reciprocal exceptional set of \(n\) admitting any integer root. If \(A(T,Y)\) is linear in \(Y\), a coprime rational expression \(p=F(n)/G(n)\) with \(F,G\in\mathbb Z[T]\) has \(G(n)\mid F(n)\); the nonzero fixed resultant identity forces \(G(n)\) to divide a fixed nonzero integer. For a nonconstant \(G\) this happens only finitely often. For a constant \(G\), \(p\) is a fixed rational polynomial of \(n\); if constant, it is eventually not exterior, and otherwise the ordinary elementary prime-value sieve gives zero density. Indeed after excluding its denominator primes, all ordinary primes split completely in the splitting field of its squarefree part furnish at least one forbidden residue for \(n\) (any such prime dividing \(p(n)>n\) is impossible when that prime is at most \(n\)). Their reciprocal sum diverges by Chebotarev and partial summation. CRT over any fixed initial set of them bounds the limiting upper density by the product of \(1-1/\ell\) factors, which tends to zero. This rank-only linear case is a zero-density assertion, not necessarily a summable-reciprocal one.

Combining with (3), every fixed finite graph menu not containing a positive-\(X\)-degree regular graph of geometric \(Y\)-degree at least two fails to cover a positive proportion of all large factorial rows by actual exterior square owners. Even if such a regular nonlinear graph is included, it must pass the actual zero-fibre, owner/cofactor capacity, and slope tests already established. The existence of an unstructured owner on every row is not ruled out.


## Full factorial-log mass with valuation residues (density-one version)

There is a complementary quantitative refinement of the one-pole mass criterion that resolves the multiplicities, rather than merely knowing which factors have roots. In fact the needed factorial valuation distribution follows from a weighted dual large sieve, without short-interval Chebotarev. We first give the general elementary averaging statement.

Fix a positive integer \(m\). For each rational prime \(\ell\), choose any set \(R_\ell\subseteq\mathbb Z/m\mathbb Z\), and put
\[
 I_\ell(n)=\mathbf1_{v_\ell(n!)\bmod m\in R_\ell},\qquad
 \theta_\ell=|R_\ell|/m,\quad w_\ell=\log\ell/\ell .
\]
We claim, uniformly in the choices of the sets \(R_\ell\), that with \(z=N/(\log N)^4\),
\[
 \frac1N\sum_{N<n\le2N}
    \left|\sum_{\ell\le z}w_\ell(I_\ell(n)-\theta_\ell)\right|^2
                                      \ll_m 1 .                          \tag{4}
\]

To prove this, partition the prime range into dyads \(U<\ell\le2U\), with the last interval truncated at \(z\), and discard the finitely many primes dividing \(m\) at a bounded total weight. Split a block at \(\sqrt{2N}\) if necessary.

First consider \(\ell\le\sqrt{2N}\) in a prime dyad. Partition the integer row interval into consecutive blocks of length \(H=\lfloor U^{3/2}\rfloor\), with at most one final partial block. For this range \(N\ge U^2/2\), hence \(H/N\ll U^{-1/2}\). For each prime declare a block bad if it contains a multiple of \(\ell^2\); the weighted fraction of such blocks (counted by their row lengths) is at most
\[
                  O(H/\ell^2+H/N)=O(U^{-1/2}),
\]
since \(\lfloor n/\ell^2\rfloor+\lfloor n/\ell^3\rfloor+\cdots\) changes only at multiples of \(\ell^2\). The total bad weight at any row is bounded by \(\sum_{U<\ell\le2U}w_\ell\ll1\) by the prime counting bound, and its mean is \(O(U^{-1/2})\). Thus its normalized \(L^2\) norm is \(O(U^{-1/4})\).

On each good block for \(\ell\), the higher valuation terms are constant, so the residue indicator is a function of \(\lfloor n/\ell\rfloor+c\) modulo \(m\), with a block-dependent but integral constant \(c\). As a periodic function of \(n\bmod m\ell\), it has mean exactly \(\theta_\ell\): for each of the \(m\) values of the quotient \(\lfloor n/\ell\rfloor\bmod m\), there are exactly \(\ell\) residues in one period. Write the centered function using additive Fourier characters with denominator \(m\ell\); the sum of squared normalized coefficients is at most one.

There are two kinds of nonzero frequencies. Those with denominator dividing \(m\) have the form \(k/m\), \(1\le k<m\), corresponding to numerator \(k\ell\). Their individual normalized coefficients have size \(O_m(1/\ell)\). Indeed the periodic indicator is constant on each of the \(m\) blocks of \(\ell\) consecutive residues, and the sum of \(e(-k j/m)\) over any such block is \(O_m(1)\). The centered constant contributes zero to a nonzero frequency. Thus these common frequencies have total weighted contribution \(O_m(1/U)\) pointwise on each row block.

Every other frequency, after reduction to lowest terms, has denominator divisible by \(\ell\), and no other prime \(>U\) outside the fixed prime divisors of \(m\) can occur in that denominator. Frequencies from distinct primes are consequently distinct and all have spacing at least \(1/(4m^2U^2)\). The dual additive large sieve (Montgomery and Vaughan, [*The large sieve*, Theorem 1](https://doi.org/10.1112/S0025579300004708)) over the integer block bounds their squared normalized \(L^2\) norm by
\[
 \ll_m (1+U^2/H)\sum_{U<\ell\le2U}w_\ell^2
 \ll_m \frac{\log(2U)}U+\frac{U\log(2U)}H.
\]
For the possibly shorter final block apply the same estimate with length \(H\) as an upper bound for the unnormalized sum (extend the trigonometric polynomial to the full length); after summing blocks and dividing by \(N\), the displayed bound changes only by a constant since \(H\ll N\). With \(H\asymp U^{3/2}\) this is \(O_m(\log(2U)/\sqrt U)\). The set of good primes and the constants \(c\) may change on each block, but all these estimates are uniform in both. Combining the bad, common and distinct frequencies, the normalized \(L^2\) norm of the whole dyad sum is \(O_m((\log(2U))^{1/2}U^{-1/4})\).

For \(\ell>\sqrt{2N}\), all higher valuation terms vanish throughout the entire row interval, so there are no bad blocks and we use length \(H=N\). The same Fourier argument gives a dyad norm
\[
                   \ll_m U^{-1}+\sqrt{\log(2U)/U}
                                 +\sqrt{U\log(2U)/N}.
\]
Finally sum the norms over prime dyads by Minkowski's inequality. The low-range norms form a convergent geometric sum. The last high-range term sums to \(O_m(\sqrt{z\log(2z)/N})=o(1)\). This proves (4). The argument works for arbitrary fixed sets \(R_\ell\); no independence or distribution of the \(\ell\)-adic digits of a single chosen row has been assumed.

Now let \(P(Z)=q\prod_i P_i(Z)^{e_i}\) be the integral one-pole polynomial from above, with splitting group \(G\), and \(m=\operatorname{lcm}_i e_i\). For every subset \(S\) of factors and every residue \(j\bmod m\), let
\[
 \delta_{S,j}=\frac1{|G|}
     \#\{g\in G:\ g\text{ fixes no root of a factor }P_i
                            \text{ with }i\notin S,\ e_i\mid j\},
 \qquad
 \bar\delta_S=\frac1m\sum_{j\bmod m}\delta_{S,j}.                         \tag{5}
\]
The good-prime Frobenius rule defines \(R_\ell\) exactly as the residue classes \(j\) in this condition for the particular Frobenius at \(\ell\) (use the empty set at the finitely many bad primes). Chebotarev and partial summation give \(\sum_{\ell\le z}w_\ell\theta_\ell=(\bar\delta_S+o(1))\log N\). By (4) and Chebyshev's inequality, outside \(O_{P,\varepsilon}(N/(\log N)^2)\) rows, the actual valuation-admissible prime mass is at least
\[
 \sum_{\substack{\ell\le z\\ I_\ell(n)=1}}
                       v_\ell(n!)\log\ell
              \ge (\bar\delta_S-\varepsilon)\log(n!).
\]
Indeed apply (4) with a fixed tolerance times \(\log N\), then \(v_\ell(n!)\ge n/\ell-1\) and \(\sum_{\ell\le z}\log\ell=O(z)=o(N)\).

At a true polynomial-factorial contact \(P(Z)=b n!\), every good prime \(\ell\le n\) divides exactly one factor \(P_i(Z)\), with \(e_i\mid v_\ell(n!)\). That factor must therefore lie in \(S\) at any prime counted above: every possible factor outside \(S\) either has no root modulo \(\ell\) or has multiplicity not dividing the actual factorial valuation. The log of the product of the factors in \(S\) is thus at least the displayed mass, whereas its exact Archimedean growth is \((\sum_{i\in S}e_i d_i/\deg P)\log(n!)+O(1)\). Consequently the stronger necessary capacity
\[
                       \bar\delta_S \le
                         \frac{\sum_{i\in S} e_i d_i}{\deg P}              \tag{6}
\]
holds outside the summable-reciprocal exceptional row set, in the sense that any strict failure excludes every contact outside that set. Unlike (2) this uses the entire factorial-log mass with valuation residues, even for \(\ell\ll\sqrt n\). Always \(\bar\delta_S\ge\delta_S\); the refinement can be strict. For example \(P(Z)=Z(Z+1)^e\), \(e\ge2\), has a simple rational zero, so its ordinary root-only capacities do not exclude it. For \(S=\{Z\}\), the new mass fraction is \(1-1/e\), exceeding its height capacity \(1/(e+1)\). This yields a separate density-one mass obstruction for such polynomials (not a claim of finiteness, and the cited polynomial-factorial power saving is quantitatively stronger). This lemma also describes how the prime-power mass is allocated in actual factorial values independently of any square-owner graph.

The result does not apply to a freely chosen non-polynomial expression of a square owner, and it is not a squarefree-infinitude theorem.


## Valuation-resolved capacities for transverse special fibres of actual factorial graphs

Write a fixed cleared graph as \(A(T,X,Y)=B(T,Y)+X C(T,Y)+X^2 D(T,X,Y)\), with \(B\not\equiv0\). As [in the original zero-fibre mass theorem](factorial-special-fiber-derangement-sieve.md), after stripping common powers of \(X,Y\), factor \(B\) over \(\mathbb Q(T)\) as
\[
                B(T,Y)=a(T)\prod_{i=1}^t f_i(T,Y)^{e_i},
\]
where \(f_i\in\mathbb Z[T,Y]\) are distinct positive-\(Y\)-degree irreducibles primitive over \(\mathbb Q[T]\). Put \(d_i=\deg_Y f_i\), \(D_S=\sum_{i\in S} e_i d_i\). Call a factor transverse if \(f_i\nmid C\) over \(\mathbb Q(T)[Y]\); if \(C=0\), none are transverse. This definition is exactly the condition ensuring that an actual root of \(f_i\) at the zero fibre does not annihilate the first \(X\)-coefficient.

Let \(m=\operatorname{lcm}_i e_i\). For \(g\) in the arithmetic splitting group \(G\) of the distinct factors over \(\mathbb Q(T)\), declare \(i\) eligible at a residue \(j\bmod m\) if \(g\) fixes a root of \(f_i\), and either \(i\) is nontransverse or \(e_i\mid j\). For each subset \(S\) set
\[
    \Delta_{S,j}=\frac{\#\{g\in G:\text{every eligible index belongs to }S\}}{|G|},
       \qquad \bar\Delta_S=\frac1m\sum_{j\bmod m}\Delta_{S,j}.              \tag{7}
\]
For any fixed exterior depth-\(h\) owner \(p\), \(A(n,n!,p)=0\) and \(B(n,p)\ne0\), outside \(O_{A,\varepsilon}(N/(\log N)^2)\) rows in a dyad, simultaneously for every \(S\),
\[
                        D_S\log p\ge
                           (\bar\Delta_S-\varepsilon)\log(n!).          \tag{8}
\]
In particular if \(h\bar\Delta_S>D_S\) for one \(S\), the actual graph contacts occur on at most a summable-reciprocal set of rows, apart from the exact \(B(n,p)=0\) branch (finite under irreducibility and positive factorial degree as before). All residue weights in (7) are exact, not independent probabilities of prime valuations.

### Exact eligibility at an actual prime

Exclude the finitely many auxiliary prime characteristics and the \(T\)-residues at each prime where any content, denominator, leading coefficient, discriminant, distinct-factor resultant, or transverse \(\operatorname{Res}_Y(f_i,C)\) vanishes. The total number of exceptional parameter residues is bounded in terms of the fixed graph. At any remaining \(\ell\le n\), actual \(p\) is a unit and \(B(n,p)\equiv0\bmod\ell\) because \(X=n!\). Exactly one factor \(f_i(n,p)\) vanishes modulo \(\ell\), and all other factors and the scalar \(a(n)\) are units. If this factor is transverse, \(C(n,p)\) is a unit by its resultant condition, and the exact graph equality gives
\[
 B(n,p)=-n!\bigl(C(n,p)+n!D(n,n!,p)\bigr),
             \qquad v_\ell(B(n,p))=v_\ell(n!).
\]
Hence \(e_i\mid v_\ell(n!)\) in the transverse case. In the nontransverse case we only use \(v_\ell(B(n,p))\ge v_\ell(n!)\); we impose no valuation-residue requirement. Thus at every good prime where all locally eligible factors lie in \(S\), the full factorial valuation is supplied by \(\prod_{i\in S} f_i(n,p)^{e_i}\).

### Averaging with both parameter and valuation residues

For each good prime \(\ell\) and \(j\bmod m\), define \(\eta_{\ell,j}(t)\) on \(\mathbb F_\ell\) as the indicator of no locally eligible factor outside \(S\), and set it to zero at the finitely many bad parameter residues described above. The local definition uses ordinary root existence in the residue field and the fixed divisibility rule on \(j\). Let
\[
 \bar\theta_\ell=\frac1{m\ell}\sum_{j\bmod m,\ t\in\mathbb F_\ell}
                                      \eta_{\ell,j}(t).
\]
The same finite-field Frobenius-coset argument as the previous zero-fibre theorem, applied separately for the finitely many \(j\), gives
\[
        \sum_{\ell\le z} w_\ell\bar\theta_\ell
                                  =(\bar\Delta_S+o(1))\log z.            \tag{9}
\]

We need the following standard additive Fourier version of the finite-field estimate:
\[
 \left|\sum_{t\in\mathbb F_\ell}\eta_{\ell,j}(t)e(a t/\ell)\right|
                                \ll_A \sqrt\ell
                         \qquad(a\ne0\bmod\ell).                         \tag{10}
\]
For completeness, on the open tame parameter line the indicator is a class function on the finite arithmetic monodromy group; the size of this group is bounded by the product of the factorials of the fixed root-cover degrees (or by the factorial of their total degree). Expand the class function in the finite group's irreducible characters; the dimensions and coefficients are bounded in terms of that fixed bound. Each character is a trace of a lisse finite-monodromy \(\overline{\mathbb Q}_\lambda\)-sheaf, with \(\lambda\ne\ell\). Tensor with the rank-one Artin–Schreier sheaf having trace \(e(a t/\ell)\). For sufficiently large \(\ell\), the original finite monodromy order is prime to \(\ell\), so tame at every omitted point; the additive sheaf is unramified on the affine line and has Swan conductor one at infinity. The tensor has no geometrically trivial quotient, since a trivial quotient would force the original sheaf to contain the inverse additive character of geometric order \(\ell\), impossible for its bounded finite monodromy. Its compactly supported \(H^0\) is zero, \(H^2\) is zero by this absence of a trivial quotient, and \(H^1\) has dimension bounded by the fixed rank and number of punctures by Grothendieck–Ogg–Shafarevich. Deligne's weight bound and the trace formula give (10). This is the same rank-one twisting principle as in the dyadic geometric rank sieve; the added sheaf here is additive instead of Kummer. Deleting the bounded number of bad residue values costs \(O_A(1)\).

We may adapt proof (4) to
\[
                 I_\ell(n)=\eta_{\ell,v_\ell(n!)\bmod m}(n\bmod\ell).
\]
On a good block of rows for \(\ell\), the remainder beyond \(\lfloor n/\ell\rfloor\) is a fixed \(c\bmod m\). The function of \(n\) is periodic modulo \(m\ell\), since in residues \(n=t+\ell j\), \(0\le t<\ell,\ 0\le j<m\), it equals \(\eta_{\ell,j+c}(t)\). Its mean is exactly \(\bar\theta_\ell\), independent of \(c\). Distinct-denominator Fourier coefficients still have squared sum at most one. For a common frequency \(k/m\), \(1\le k<m\), the normalized coefficient is
\[
 \frac1{m\ell}\sum_{j\bmod m}e(-k\ell j/m)
           \sum_{0\le t<\ell}\eta_{\ell,j+c}(t)e(-kt/m).
\]
Complete the innermost sum using the finite additive Fourier expansion of the geometric progression \(e(-kt/m)\) on \(t=0,\ldots,\ell-1\). The sum of absolute values of its normalized Fourier coefficients is \(O_m(\log(2\ell))\), by the geometric-series bound \(O(\min(1,1/(\ell\|a/\ell+k/m\|)))\) and harmonic summation by distance from the nearest frequency. Its mean is \(O_m(1/\ell)\). Estimate (10) for the nontrivial frequencies, and the trivial bound for the zero frequency, now bound the common Fourier coefficient by \(O_{A,m}(\ell^{-1/2}\log(2\ell))\). This suffices for convergence of the dyad norms just as the earlier \(O_m(1/\ell)\) bound did. All bad-block estimates, distinct-denominator large sieve bounds and high-prime treatment of (4) remain unchanged. Therefore (4) holds here with \(\bar\theta_\ell\) replacing \(\theta_\ell\).

Combine this variance bound, (9), and the same Chebyshev/Legendre conversion to full factorial-log mass. Outside \(O_{A,\varepsilon}(N/(\log N)^2)\) rows, the primes with \(I_\ell(n)=1\) supply mass at least \((\bar\Delta_S-\varepsilon)\log(n!)\). At actual rows that mass must enter the subproduct over \(S\) by exact eligibility. Its actual height is at most \(D_S\log p+O_A(\log n)\), proving (8). No assumption on the distribution of the owner \(p\) itself was made.

### A case not detected by the root-only mass test

For example, suppose the special fibre is \(B=(Y-1)(Y-2)^2\) and the first \(X\)-coefficient is 1. Both factors always have a root in the residue field for good parameter values. In the previous root-only mass theorem every proper subset therefore had zero derangement fraction. The total-degree capacity \(D=3\) also did not exclude an actual square owner by \(h=2\). But with \(S=\{Y-1\}\), precisely the odd valuation residues render the double factor ineligible, so \(\bar\Delta_S=1/2\). Thus at square depth the inequality is critical (\(2\bar\Delta_S=D_S=1\)), and at depth three the valuation-resolved test is strict even though the total-degree root-only capacity is critical. If the Archimedean slope of the prescribed owner graph is below \(1/2\), the strict graph-slope restriction from the previous note excludes even true square depth here. More generally, take \(B=(Y-1)(Y-2)^e\), \(e\ge3\), transverse first coefficient 1. Now \(\bar\Delta_S=1-1/e\) and \(D_S=1\), so the strict obstruction operates at actual square depth, despite the absence of any root-only derangement. These are genuine new tests on fixed graphs with repeated special factors; they do not show that unrestricted factorial owners have such descriptions.


## Higher zero-fibre Newton polygons: valuation costs, not just eligibility

The first-coefficient transverse condition is a special case of a more precise local restriction that uses **every** factorial-input coefficient of the fixed graph. Let
\[
            A(T,X,Y)=\sum_{r\in\mathcal R} X^r C_r(T,Y),
                \quad C_0=B\ne0,
\]
where \(\mathcal R\subseteq\mathbb Z_{\ge0}\) is finite and each \(C_r\) is nonzero. Keep the distinct fixed irreducible \(Y\)-factors \(f_i\) of \(B\), degrees \(d_i\). For each \(i,r\) put
\[
                     e_{i,r}=\operatorname{ord}_{f_i} C_r
                          \quad\text{in }\mathbb Q(T)[Y].
\]
Thus \(e_{i,0}=e_i\ge1\). Define \(\mathcal L_i\) to be the finite set of positive rational numbers \(\lambda\) at which the minimum of the finitely many affine functions
\[
                             r+e_{i,r}\lambda,\qquad r\in\mathcal R
\tag{11}
\]
is attained at least twice. These are the positive slopes of the local lower Newton polygon, with the sign convention in (11). Finiteness follows because distinct indices \(r\) have distinct intercepts. Every such slope is at least \(1/e_i\), since a minimum tie, or even the first possible crossing of the \(r=0\) term, cannot occur when \(0<e_i\lambda<1\).

For a genuine contact \(A(n,n!,p)=0\), \(B(n,p)\ne0\), let \(\ell\le n\) be a good auxiliary prime as before, further excluding zeros of the nonzero denominators and resultants in the finitely many identities
\[
              C_r=f_i^{e_{i,r}}D_{i,r},\qquad f_i\nmid D_{i,r},
\]
in \(\mathbb Q(T)[Y]\). Thus all scalar denominators and the residual factors \(D_{i,r}\) are local units on any specialized root of \(f_i\). As before one and only one \(f_i(n,p)\) vanishes modulo \(\ell\). Set \(v=v_\ell(n!)>0\) and \(a=v_\ell(f_i(n,p))>0\). Then the exact valuations of all the nonzero summands of \(A(n,n!,p)\) are
\[
                              r v+e_{i,r}a.
\]
A sum equal to zero cannot have a uniquely minimal finite valuation. Consequently \(a/v\in\mathcal L_i\). If \(\lambda=A_\lambda/B_\lambda\) in lowest terms, the integrality of \(a\) additionally forces \(B_\lambda\mid v\). This yields exact valuation restrictions at every good prime, including nontransverse factors, with no assumption of statistical independence of their lifts.

Let \(m\) be the least common multiple of the denominators of all the slope sets (use \(m=1\) when all are empty). For an arithmetic Galois element \(g\) of the distinct factor splitting field and a residue \(j\bmod m\), consider the possible pairs \((i,\lambda)\) with \(g\) fixing a root of \(f_i\), \(\lambda\in\mathcal L_i\) and \(B_\lambda\mid j\). Fix nonnegative real weights \(w_i\). Define
\[
       \kappa(g,j)=\min_{(i,\lambda)\text{ possible}} w_i\lambda,
       \qquad
       \bar\kappa=\frac1{m|G|}\sum_{j\bmod m,\,g\in G}\kappa(g,j).
\tag{12}
\]
If the possible set is empty, assign any fixed finite nonnegative sentinel cost \(K_*\): at a true contact this case cannot occur at a good prime, so the particular sentinel is immaterial to the lower bound there. One may, for instance, take \(K_*>1+\sum_i w_i d_i\) when useful. The following strengthened capacity holds outside \(O_{A,w,K_*,\varepsilon}(N/(\log N)^2)\) rows:
\[
         \left(\sum_i w_i d_i\right)\log p
                         \ge(\bar\kappa-\varepsilon)\log(n!).            \tag{13}
\]
In particular if \(h\bar\kappa>\sum_i w_i d_i\) for genuine depth \(h\), the fixed graph has only a summable-reciprocal exceptional set of contacts (and the exact zero-fibre branch is finite as before).

To prove (13), on each good finite-field fibre at \(T=t\) and residue \(j\), define the analogous minimum cost from the locally existing roots and the finite slope list, or \(K_*\) if no pair exists. Set cost zero on the bad parameter residues. This function takes a finite fixed set of real values. Each of its level sets is a Frobenius class function at fixed \(j\), with the same uniform additive Fourier bound and arithmetic prime averaging as the preceding section. Apply the blockwise valuation-residue mass argument linearly to the finitely many level indicators. For nonnegative costs it gives, outside the stated exception set, an actual total weighted prime valuation mass at least \((\bar\kappa-\varepsilon/2)\log(n!)\), by the same Legendre lower bound; its application needs only fixed finitely many values, so all constants remain fixed. At a genuine contact and every such prime \(\ell\), the unique actual factor \(f_i\) and its slope \(a/v\) are among the possible pairs, hence
\[
          \sum_i w_i v_\ell(f_i(n,p)) \ \ge\
                         \kappa_\ell(n)\,v_\ell(n!).
\]
Summing over auxiliary primes and using nonzero integer evaluations gives the lower bound for \(\sum_i w_i\log|f_i(n,p)|\). Its upper bound is \((\sum_i w_i d_i)\log p+O_{A,w}(\log n)\). This proves (13) with the stated tolerance.

For an example strictly beyond the transverse test at square depth, consider
\[
                  A(T,X,Y)=(Y-1)^3+T X(Y-1)+X^2 .
\]
It is irreducible: as a polynomial linear in \(T\), its coefficient \(X(Y-1)\) and constant \((Y-1)^3+X^2\) are coprime. Over \(\overline{\mathbb Q(X)}\) the rational function \(T=-((Y-1)^3+X^2)/(X(Y-1))\) has degree three, so the root cover is also geometrically irreducible. Its sole zero-fibre factor \(Y-1\) is nontransverse, with the local affine functions \(3\lambda,1+\lambda,2\), and the possible slopes \(1/2,1\). For odd factorial valuations only slope 1 is possible; for even valuations the minimum allowed slope is \(1/2\). Taking \(w_1=1\) gives \(\bar\kappa=3/4\) and total degree cost 1. Hence \(2\bar\kappa=3/2>1\) excludes genuine square-depth contacts except on a summable set of rows. The previous root-only and transverse capacity tests see just one rational root of multiplicity three and cannot exclude it at \(h=2\). More generally for \(A=(Y-1)^e+T X(Y-1)+X^2\), \(e\ge3\), the positive slopes are \(1/(e-1)\) and 1; at residues not divisible by \(e-1\) only slope 1 is possible. The mass \(\bar\kappa=1-1/(e-1)+1/(e-1)^2\) exceeds \(1/2\), giving strict square-depth exclusion. These are tests on prescribed graphs, not an assertion that arbitrary square owners belong to them.

The exact local Newton test and cost formulation apply equally to a genuine actual cofactor \(y=(n!+c)/p^h\) in place of \(p\), dropping the finitely many auxiliary primes dividing \(c\) so that \(y\) is a unit. Joint weighted costs for true owner and cofactor can again be combined with the exact height identity \(h\log p+\log y=\log(n!+c)\). This refines the existing chosen-graph obstruction without assuming a graph constraint on arbitrary exterior prime square owners.


## Low-degree zero fibres and near-root actual owners

There is a particularly direct consequence for fixed graphs whose cleared zero fibre has small owner degree, independent of their Galois action. Let \(A(T,X,Y)\) be irreducible, genuinely \(X\)-dependent, and \(B(T,Y)=A(T,0,Y)\not\equiv0\) after stripping powers of \(X,Y\), as above. Write \(d_0=\deg_Y B\). For any actual square owner \(p\), except for the finite \(B(n,p)=0\) branch, the exact relation gives \(n!\mid B(n,p)\), so
\[
                         \log(n!)\le d_0\log p +O_A(\log n).
\tag{14}
\]
If \(p^h\mid n!+c\), then \(\log p\le\log(n!)/h+o(1)\). Thus \(d_0<h\) directly excludes all sufficiently large rows. If \(d_0=h\), then \(k=(n!+c)/p^h\) is positive for large \(n\) and satisfies \(\log k=O_{A,h,c}(\log n)\), by (14); in particular \(k\le n^C\) for a fixed \(C\). For square depth \(h=2\), the parity kernel of \(n!+c=p^2 k\) is at most \(k\). The unconditional [small parity kernel bound](factorial-small-parity-kernels.md), applied at fixed shift and fixed \(C\), bounds the number of such actual rows up to \(X\) by \(O_{A,c}((\log X)^3)\). Consequently **every fixed irreducible genuinely factorial-dependent graph with cleared zero fibre of owner degree at most two has only a summable-reciprocal set of actual square-owner rows**, even if its root-cover geometry or the higher local valuation cost does not give any additional obstruction.

The analogous statement at every fixed depth \(h\ge2\) can also be made pointwise with the named checked effective Ridout input: the [smooth-backbone power-free kernel theorem](effective-ridout-smooth-backbone-powerfree-kernels.md) gives a lower bound \((n!)^{\xi_h}\), \(\xi_h>0\), for the \(h\)-power-free part of \(n!+c\) for all sufficiently large \(n\). The latter part divides \(k\) in the degree-equality case, contradicting \(k\le n^C\). This dependent variant excludes all large actual contacts whenever \(d_0\le h\). It introduces no new external input beyond that earlier theorem, and the preceding square-depth reciprocal-summable result does not require effective Ridout.

These are near-root and fixed-graph statements only. A singleton square owner of intermediate height may have a graph with a larger zero fibre or no fixed graph at all.


## Uniform growing valuation moduli for the actual factorial mass

The blockwise argument gives a separate distribution theorem about \(n!\) itself, with growing moduli. Fix \(A,K>0\). There is \(B=B(A,K)>A+2\) such that, putting \(U_0=(\log N)^B,\ z=N/(\log N)^B\), outside \(O_{A,K}(N/(\log N)^K)\) rows \(N<n\le2N\), simultaneously for every integer \(1\le m\le(\log N)^A\) and \(j\bmod m\),
\[
 \sum_{\substack{U_0<\ell\le z\\ v_\ell(n!)\equiv j\bmod m}}
                   v_\ell(n!)\log\ell
                 =(1+o(1))\frac{\log(n!)}m,                            \tag{15}
\]
uniformly in the row, modulus and residue. One can additionally restrict the auxiliary primes to any one of finitely many fixed positive-density Frobenius classes (or fixed conjugacy-invariant sets in a fixed number field), replacing the right side by its prime-density multiple. This is a large-prime **valuation-weighted** distribution theorem for the factorial, not a distribution theorem for valuations of \(n!+c\).

To see the growing-modulus uniformity, apply the proof (4) only on dyads contained in \((U_0,z]\), or their partial endpoint intervals. For \(m\le(\log N)^A\) all these primes exceed \(m\), so no prime in this range divides \(m\). All bad-block estimates are independent of \(m\), and the Fourier coefficient square sum is at most one even for an arbitrary subset of residues \(R_\ell\). A common frequency \(k/m\), \(0<k<m\), has normalized coefficient \(O(m/\ell)\): the sum on each of the \(\ell\)-long blocks is \(O(m)\), and there are at most \(m\) blocks. There are at most \(m-1\) common frequencies. Their total contribution is bounded pointwise by \(O(m^2/U)\) since \(\sum_{\ell\sim U}w_\ell=O(1)\). The other frequencies have spacing at least \(1/(4m^2 U^2)\). The dual large sieve hence bounds their blockwise mean square by
\[
                      O\bigl(\log(2U)/U+
                                  m^2 U\log(2U)/H\bigr).
\]
For \(\ell\le\sqrt{2N}\) take \(H\asymp U^{3/2}\) and add the bad-block norm \(O(U^{-1/4})\); for \(\ell>\sqrt{2N}\) take \(H=N\), with no higher factorial valuation terms present. Taking square roots and summing over dyads gives the uniform normalized \(L^2\) bound, for any predetermined choices \(R_\ell\),
\[
 \left(\frac1N\sum_{N<n\le2N}\left|
    \sum_{U_0<\ell\le z} w_\ell(I_\ell(n)-\theta_\ell)\right|^2\right)^{1/2}
 \ll \frac{m^2}{U_0}
      +\frac{(m+1)\sqrt{\log(2U_0)}}{U_0^{1/4}}
      +m\sqrt{\frac{z\log(2z)}N}.                                      \tag{16}
\]
All constants here are absolute. Endpoint truncation of a prime dyad does not increase any of the upper estimates. Formula (16) is uniform in the residue sets, but it is not a simultaneous assertion over arbitrary exponentially many possible menus.

For each \(m,j\) use \(R_\ell=\{j\}\), or \(R_\ell=\varnothing\) on primes outside a prescribed Frobenius class. Choose \(B\) large enough in terms of \(A,K\) that the right side of (16) is, for example, \(O((\log N)^{-K-4A-10})\). By Chebyshev and a union bound over at most \(O((\log N)^{2A})\) pairs (and finitely many fixed classes), outside the stated exceptional rows all these weighted sums differ from their deterministic means by at most \((\log N)^{-A-2}\). The deterministic mean for one residue is
\[
         \frac1m\sum_{U_0<\ell\le z} \frac{\log\ell}{\ell}
                    =(1+o(1))\frac{\log N}m
\]
by Mertens (or \((\delta+o(1))\log N/m\) for a fixed positive-density Frobenius set of density \(\delta\), by Chebotarev and partial summation). The error just obtained is negligible relative to these means even at the largest \(m\).

Finally replace \(n w_\ell\) by \(v_\ell(n!)\log\ell\). The absolute error over all primes in this range, without any residue restriction, is \(O(z+n/U_0)\), using \(v_\ell(n!)=n/\ell+O(1+n/\ell^2)\) and Chebyshev's prime-sum bounds. It is \(o(n\log N/m)\) uniformly in \(m\). Since \(n\log N\sim\log(n!)\) uniformly on the dyad, this proves (15). In particular actual factorials, on density-one rows, allocate asymptotically equal logarithmic prime mass to every residue of each specified modulus up to a fixed power of \(\log n\), once the low and very highest prime ranges of negligible total mass are omitted. Restoring these omitted primes preserves the corresponding lower bounds, but need not preserve the uniform relative error for individual residues at growing \(m\).
