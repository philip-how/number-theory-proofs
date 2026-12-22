# Simultaneous exclusion of every fixed polynomial-shaped dyadic square-owner menu

22 December 2026. AI-assisted proof note. This is a restriction on actual primitive repeated-prime owners, not an unrestricted squarefree-infinitude theorem. No human review or priority claim.

## Theorem

Fix a finite menu of integer polynomials (F_i(T)), and a finite menu of nonnegative dyadic colors (s). There is a positive-density set of prime ranks (r) on which, for all sufficiently large (r), simultaneously for every (F_i,s) and integer (k\ge1), there is **no** odd prime (p=F_i(2^k)) satisfying
[
\operatorname{ord}_p(2)=2^{s+1}r,
\qquad p^2\mid 2^{2^sr}+1.
]
The density may depend on the polynomial menu, but there is no restriction on its size, polynomial degrees, or coefficients. The argument is unconditional.

In fact the same positive-density set works for all colors with (2^s\le\exp((2-\epsilon)(\log r)^\tau)), for a fixed (epsilon>0) and the constant (	au>0) in Pappalardi's order theorem below.

### 1. Reduction to a short exponent

A fixed polynomial or bounded set of (k) gives finitely many candidate primes and hence finitely many primitive ranks. If an integer polynomial is reducible into two nonconstant integer factors, both factor magnitudes eventually exceed one, incompatible with prime value. Nonprimitive content, negative leading coefficient, and an irreducible polynomial with zero constant term likewise leave only finitely many prime values at positive powers of two. Thus reduce to primitive irreducible (F\in\mathbb Z[T]) of positive leading coefficient and nonzero constant term.

If (F=\Phi_m) is cyclotomic, put (X=2^k). For large (k), (p=\Phi_m(X)\gg mk), so (p\nmid m). Separability of (T^m-1\) modulo (p) shows that only one cyclotomic factor of (X^m-1) is divisible by (p). That factor is exactly (p), so (v_p(2^{mk}-1)=1). For (D=\operatorname{ord}_p(2)=2^{s+1}r\) we have (D\mid mk), whence (v_p(2^D-1)=1) and (v_p(2^{D/2}+1)=1). Thus no primitive square owner arises.

For each remaining polynomial, the [actual polynomial-shape norm–Padé theorem](dyadic-squareowner-polynomial-shape-norm-pade.md), including its nonmonic extension, gives
[
 k=O_F(\sqrt N)
\quad\text{whenever }p=F(2^k)\text{ is prime and }p^2\mid 2^N+1.
]
The constant is uniform for sufficiently large (k); the finitely many bounded (k) are irrelevant to large primitive rank. Consequently (k=O(\sqrt{2^s r})) for our fixed finite menu. Also (r\mid p-1), so
[
 F(2^k)-1\equiv0\pmod r.\tag{1}
]

### 2. A Kummer class blocking every independent root of the menu

Take a fixed finite Galois extension (K/\mathbb Q) splitting all (F_i(T)-1) from the reduced menu, and its finite set (A) of distinct nonzero roots. Exclude finitely many primes of bad reduction, including denominators and leading coefficients.

Partition (A) according to whether (alpha) and (2) are multiplicatively dependent modulo roots of unity. Each dependent root satisfies a fixed relation (alpha^m=2^a), (m>0, a\in\mathbb Z), after clearing torsion.

For the independent roots, take a finite set (S) of prime ideals of (K) containing all their nonzero valuations and those of (2). These elements lie in the finitely generated (S)-unit group. Every (ell)-th root in (K) of an (S)-unit is itself an (S)-unit, by valuations outside (S).

Modulo torsion the (S)-unit group is a free integer lattice. For each independent (alpha), its lattice vector and that of (2) have a nonzero (2\times2) minor. Choose one odd prime (ell) exceeding the number of independent roots and not dividing these fixed minors or the torsion order. Their classes in (K^*/K^{*\ell}) are thus linearly independent for each pair ((2,alpha)) individually.

Put (M=K(\zeta_\ell)). The norm gives injectivity (K^*/K^{*\ell}\to M^*/M^{*\ell}), since ([M:K]\mid\ell-1) is coprime to (ell). Let (V) be the vector space generated over (mathbb F_\ell) by these classes in (M^*/M^{*\ell}). In the dual of (V/\langle2\rangle), a demand to vanish on a specified independent root excludes (if nonvanishing is required) one proper hyperplane. Fewer than (ell) proper hyperplanes cannot cover this dual, simply by counting. Choose a linear functional (chi) that kills the class of (2) but is nonzero on every independent root.

By Kummer theory the functional gives (h\in\operatorname{Gal}(E/M)), where
[
 E=M(2^{1/\ell},\alpha^{1/\ell}:\alpha\in A\text{ independent}).
]
It fixes all (ell)-th roots of (2) but no (ell)-th root of an independent (alpha). The extension (E/\mathbb Q) is Galois: (M/\mathbb Q) is Galois, independence of the roots is Galois invariant, and all conjugate radical roots belong to (E).

The rational Frobenius conjugacy class of (h) has positive prime density by Chebotarev. Each of these rational primes (r) splits completely in (M), since the restriction of every conjugate of (h) to (M) is identity. At each prime over (r), Frobenius still fixes the (ell)-th roots of (2) and fixes no (ell)-th root of any independent menu root: conjugation permutes those roots and replaces (zeta_\ell) by a unit power.

After excluding the finitely many bad primes, reduction is separable for all these radical equations, and (zeta_\ell) is already in the degree-one residue field (mathbb F_r). Therefore (2) is an (ell)-th power in (mathbb F_r), whereas each independent (alpha) is not, under every chosen reduction embedding. In particular no power (2^k) can coincide with any independent root of the menu, for **any** exponent (k).

If the independent-root set is empty, skip this Kummer construction and take the full set of rational primes instead; no independent roots then need blocking.

### 3. Clearing dependent roots

A dependent root reducing to (2^k) would give
[
 2^{mk-a}\equiv1\pmod r.
]
The case (mk-a=0) is a fixed (k) and hence irrelevant. Otherwise the order (operatorname{ord}_r(2)) is at most (O(\sqrt{2^s r})) by Section 1.

Pappalardi's theorem on the order of finitely generated subgroups of (mathbb Q^*) modulo primes, in rank one, gives on a density-one set of primes (r)
[
 \operatorname{ord}_r(2)\ge\sqrt r\exp((\log r)^\tau)
]
for some fixed (	au>0) (take (	au) smaller if necessary). See Francesco Pappalardi, *On the Order of Finitely Generated Subgroups of Q*(mod p) and Divisors of p−1*, Journal of Number Theory **57** (1996), 207–222, [DOI](https://doi.org/10.1006/jnth.1996.0044).

This contradicts the dependent-root order bound for all fixed (s), and uniformly for (2^s\le\exp((2-\epsilon)(\log r)^\tau)). Intersecting the density-one order set with the fixed Chebotarev class retains its positive density. On that class neither dependent nor independent roots can realize (1), because all roots split in the degree-one residue field (and leading coefficients are units). This proves the theorem.

For any fixed bounds on degree and coefficient height there are finitely many integer polynomials, so the theorem clears their whole menu. Diagonally one can choose increasing prime ranks along which a primitive repeated prime owner's polynomial representation complexity, if such owners exist, must tend to infinity. This is expressly not a statement excluding arbitrary primes.

## Quantitative upper-density bound for the excluded shapes

For a fixed monic irreducible noncyclotomic (F) of degree (d), let (R>1) be its maximum root modulus and (\mathcal M(F)>1) its Mahler measure. Delete from (F(T)-1) the monomial factors and all irreducible factors whose roots are multiplicatively dependent with (2) modulo torsion (with full multiplicity). The remaining primitive integer polynomial (G) has degree (g). The deletion is Galois invariant, and the density-one order argument from above already clears every dependent root.

For fixed (s), the cited Padé and Mahler-height bounds (applied with actual depth at least two) give for a repeated prime owner at rank (r\le Y)
[
 k^2\le(1+o(1))\frac{2^sY}{\log2}
 \min\left(\frac{\log R}{2},\frac{\log\mathcal M(F)}{d}\right).
]
Call the square root of the right side (K_Y). Suppose the admissible (k)'s also lie in a fixed union of congruence classes of density (delta) (take (delta=1) otherwise). Except for a density-zero set of ranks and finitely many primes, (r\mid G(2^k)). The logarithm of the product of the nonzero (|G(2^k)|) for admissible (k\le K_Y) is
[
 \frac{\delta g\log2}{2}K_Y^2+O_F(K_Y)
]
with the implicit constant also depending on the fixed congruence classes. Every distinct exceptional prime (Y/(\log Y)^2<r\le Y) contributes at least ((1-o(1))\log Y) to the product. Smaller primes are negligible in relative density. By the prime number theorem the upper relative density of ranks having the specified primitive square-owner shape is at most
[
 \min\left(1,\delta g\,2^s
 \min\left(\frac{\log R}{4},\frac{\log\mathcal M(F)}{2d}\right)\right).
]
For (g=0) the exceptional density is zero. For finite menus this numerical upper bound may be combined by a union bound, but the main theorem is stronger for arbitrary large fixed menus: it obtains a positive avoidance density even when the numerical sum exceeds one.

## A necessary prime-rank depth constraint at higher powers of the rank

The Kummer construction also gives a structural constraint at primitive ranks (D=2^{s+1}r^j), for fixed (j\ge2), on the same positive-density class of prime parameters (r) (intersected with the order-density-one set). Now the actual Padé bound gives (k=O(r^{j/2})) for fixed (s).

Since (r^j\mid p-1=F(2^k)-1), a reduction root is still required. Independent roots remain excluded by Kummer regardless of (k). Let a dependent root (alpha) reducing to (2^k) have multiplicity (b) in (F(T)-1) and relation (alpha^m=2^a). Outside finitely many bad primes, distinct roots have distinct reductions and all embeddings are degree-one unramified. Therefore at the chosen local embedding,
[
 v_r(2^k-\alpha)\ge h=\lceil j/b\rceil,
 \qquad r^h\mid 2^{mk-a}-1.
]
For the latter implication use the difference of (m)-th powers and clear any fixed negative power of (2), a local unit. Again (mk-a=0) is excluded at large rank.

Write (w_r=v_r(2^{\operatorname{ord}_r(2)}-1)). The ordinary LTE formula is
[
 \operatorname{ord}_{r^h}(2)=\operatorname{ord}_r(2) r^{\max(0,h-w_r)}.
]
Pappalardi's lower bound and the upper bound (|mk-a|=O(r^{j/2})) therefore force
[
 \max(0,h-w_r)<(j-1)/2.\tag{2}
]
For a simple dependent root ((b=1)), this is (w_r>(j+1)/2). In particular a rank (2^{s+1}r^2) polynomial-shaped repeated owner forces (r) itself to be Wieferich; a rank with (j=3) forces its intrinsic depth to be at least three. This is a necessary condition **on the selected prime parameters**, not a claim that the positive-density Kummer class must contain ordinary primes. No non-Wieferich distribution in that class is assumed.
