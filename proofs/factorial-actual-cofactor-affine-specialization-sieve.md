# Unconditional solvable prime-degree actual near-product exclusion using a specialization larger sieve
AI-assisted partial result, 28 December 2026, internally checked by a separate proof audit. This complements the audited [unconditional nonsolvable prime-degree cofactor theorem](factorial-square-owner-cofactor-near-product-unconditional.md) and removes the solvable affine branch in a quantified small-span regime with at least one solitary critical value. No generic singleton exclusion.

Fix odd prime r≥7, fixed c>0 integral, sign s=±1, F=n!/c (n sufficiently large), p>n actual exterior prime with p²|F+s. Suppose T=(F+s)/p² has the factorization
\[
 T=P(a),\quad P(U)=\prod_{i=1}^r(U+d_i),\quad
 0=d_1<d_2<\cdots<d_r\le n^\delta,\qquad a\in\mathbb Z_{>0}.
\]
Assume P has at least one solitary critical value, i.e. a value of P at a critical point achieved by no other critical point. (All r−1 critical points are simple and real by strictly interlacing P' with its distinct real roots; none has value zero.) Suppose p≤n^K, K>1 fixed. Define the affine root-bearing cycle proportion in S_r by
\[
 b_r=\frac{1}{r!}
 +\sum_{\substack{d\mid r-1\\d>1}}\frac{1}{d^{(r-1)/d}((r-1)/d)!}.
\]
Then if
\[
 K b_r+(r-1)\delta<\frac13,
\]
the number of actual rows X≤n≤2X with such a factorization is O_{r,K,\delta,c,\epsilon}(X^{2/3+Kb_r+(r-1)\delta+\epsilon}), for every sufficiently small fixed ε>0; in particular o(X). This is unconditional, including both solvable and nonsolvable degree-r Galois groups. For r=7, b_r=1/5040+1/48+1/18+1/6≈0.24325, allowing K<1.370 and small positive δ; r=11 gives b_r≈0.12026, allowing K<2.77. More generally b_r=1/r+O(r^{-2}), so every fixed polynomial owner height is accommodated by choosing a sufficiently large fixed prime number of factors r and sufficiently small positive δ. No assumption of genericity of the actual offsets is made except the explicitly stated solitary critical value.

## 1. Affine Galois group cycle types
The polynomial G(U)=p²P(U)−s has G(a)=F. It is irreducible over Q_p because all roots have valuation −2/r (Newton polygon; constant p-unit since d_1=0), so every local root field has ramification degree divisible by the prime r. In particular its rational Galois group is transitive of prime degree. The previous note already excludes on all but O(X^{2/3+ε}) rows those actual profiles with nonsolvable group, for any fixed polynomial p and span.

A solvable transitive permutation group of prime degree r embeds into AGL(1,r): its primitive action has a regular minimal normal elementary abelian subgroup (here order r), followed by its normalizer. Thus every group element is conjugate in S_r to an affine map x↦u x+v on F_r. If u=1, the map is identity or an r-cycle. If u≠1, there is exactly one fixed point; with multiplicative order d=ord(u)>1, every other orbit has length d. It has cycle type (1,d^{(r−1)/d}). The fraction of S_r in these root-bearing cycle types is exactly b_r above, since the centralizer size of type (1,d^m) is d^m m!. Even before using any root-cover restriction, the only additional permitted type is the r-cycle of fraction 1/r. The leading term in b_r comes from d=r−1, namely 1/(r−1). For m=(r−1)/d≥2, use m!≥(m/e)^m and d^m m!≥((r−1)/e)^m; summing a geometric tail in m gives O(r^{-2}). Thus b_r=1/r+O(r^{-2}).

## 2. Uniform auxiliary prime criterion in the owner parameter
Work on the dyad and fix one offset tuple. Let D(V)=Disc_U(P(U)−V), a nonzero integral polynomial of degree r−1, with leading coefficient up to sign r^r; over an algebraic closure its roots are exactly critical values with multiplicities equal to counts of critical points giving that value. (This follows from the resultant with P'.) In particular D(0)≠0, and at least one squarefree irreducible factor of D has multiplicity exactly one by the solitary hypothesis.

Write D(V)=b∏ f_j(V)^{e_j} with b an integer content up to sign, f_j distinct primitive irreducible integer polynomials, and let U_0=∏ f_j. Exclude auxiliary primes ℓ≤r or dividing the nonzero integer
\[
 B=b\,\operatorname{lc}(U_0)\,U_0(0)\,\operatorname{Disc}(U_0)\,
 \operatorname{Disc}(P') \,r\, \prod_{q\mid c} q.
\]
(For degree-one polynomials their discriminant is 1; r fixed.) This integer has absolute height at most X^C for some fixed C depending on r,δ,c. Indeed all P coefficients have polynomial height in X, the fixed-degree resultant D likewise. Every primitive factor of D has bounded degree, leading coefficient dividing lc(D), and roots among D roots of polynomial size by the elementary Cauchy bound; all its coefficients and therefore U_0 and the displayed discriminants have polynomial height. Nonvanishing of Disc(P') follows from derivative interlacing, and of Disc(U_0) from its construction. For these good primes, all reduced f_j preserve degrees and are relatively prime and separable, P' has simple roots, and at least one nonzero simple critical value survives over the algebraic closure of F_ℓ. We also discard finitely many small ℓ if convenient.

Over \bar F_ℓ(v), P(U)−v is irreducible of degree r: equivalently [\bar F_ℓ(U):\bar F_ℓ(P(U))]=r, the degree of the rational map P. Replace v by s/z², with z transcendental. The base change is degree 2, so the degree-r extension stays irreducible (its intersection with the quadratic Galois extension has degree dividing gcd(r,2)=1; a quadratic extension disjoint from the root field suffices). At a nonzero simple critical value the original map has precisely one simple ramification point and all other roots simple, so in its splitting field the tame inertia cycle is a transposition (ℓ>r). The quadratic change is unramified there and leaves this inertia unchanged. Therefore the geometric splitting group of z²P(U)−s over \bar F_ℓ(z) is transitive of prime degree and contains a transposition, hence S_r. In detail any transitive prime-degree permutation group is primitive; the subgroup generated by conjugates of a transposition corresponds to the connected components of the graph of its conjugate edges, an invariant block system. Nontrivial edges and primitivity force connectedness, so these transpositions generate S_r. The arithmetic splitting group over F_ℓ(z) also equals S_r, since it is a subgroup of S_r containing the geometric group. In particular the splitting field has constant field exactly F_ℓ.

We can now use the finite-field Chebotarev theorem uniformly with O_r(√ℓ) error in each conjugacy class. For explicit primary source see J. C. Andrade, L. Bary-Soroker and Z. Rudnick, *Shifted convolution and the Titchmarsh divisor problem over F_q[t]*, Theorem 3.1 (https://royalsocietypublishing.org/doi/pdf/10.1098/rsta.2014.0308), a monic separable polynomial over F_q[z] with constant field F_q has the conjugacy-class counting error bounded by a constant depending only on total degree (and number of parameters, here one), times q^{1/2}. Apply it to the monic equivalent F_z(V)=z^{2r}P(V/z²)−s z^{2r−2}, of total degree ≤2r. For z≠0 it parametrizes exactly the same permutations. Equivalently a regular finite Galois cover of P^1 of group S_r with at most 2r geometric branch points has genus O_r(1) by tame Riemann–Hurwitz; the standard twist and Weil bound give the same uniform count. Values z=0 or where specialization is not separable contribute only O_r(1) additional residues, since the polynomial discriminant as a polynomial in z is nonzero with bounded degree and the leading coefficient degeneracy occurs at z=0 only.

For an actual integer candidate p with solvable group, every good auxiliary ℓ where the specialization is separable and p is nonzero mod ℓ has Frobenius cycle type among the affine types described above (ordinary factorization type theorem at unramified primes). Moreover choose only auxiliary primes ℓ≤X: for sufficiently large n, n!/c is divisible by all ℓ≤X (fixed c), so G(a)≡0 modℓ, and the factorization always has a linear root. The r-cycle is forbidden. Therefore the allowed residues for p number at most
\[
 \nu(\ell)\le b_r\ell+O_r(\sqrt\ell),
\]
uniformly in the fixed offset tuple. This is not a conjectural number-field Chebotarev step: the cover over the auxiliary finite field has actual full geometric S_r and bounded complexity. The p-candidates satisfy p>X, so are certainly nonzero mod any auxiliary ℓ≤X.

## 3. Gallagher larger sieve, uniformly with moving offsets
For completeness, let S be all actual owner integer candidates in the dyad with a fixed tuple and solvable group, in [1,N] with N=ceil((2X)^K). Use only good auxiliary primes ≤Q. The larger sieve inequality is
\[
 |S|\le\frac{\sum_{\ell\le Q,\mathrm{good}}\log\ell-\log N}
 {\sum_{\ell\le Q,\mathrm{good}}(\log\ell)/\nu(\ell)-\log N},
\]
when the denominator is positive. This follows by counting ordered unequal pairs congruent modulo auxiliary primes weighted by logℓ, each unequal pair contributing at most log N, and lower bounding modulo-ℓ pair collisions by Cauchy–Schwarz (at least |S|²/ν(ℓ)−|S|). If a ν is zero, S is empty and there is nothing to prove.

The finite field bound yields
\[
 \sum_{\ell\le Q,\mathrm{good}}\frac{\log\ell}{\nu(\ell)}
 \ge b_r^{-1}\sum_{\ell\le Q,\mathrm{good}}\frac{\log\ell}{\ell}-O_r(1)
 = b_r^{-1}\log Q-O_{r,\delta,c}(\log\log X+1),
\]
since ∑_ℓ(logℓ)/ℓ^{3/2} converges, and excluded primes divide B of polynomial height in X. To see the latter loss, sum bad primes ≤log X by Mertens' prime log sum, giving O(log log X); at primes >log X use ∑_{ℓ|B} logℓ≤log|B|=O(log X) and divide by log X. Choose Q=floor(X^{Kb_r+η}) for small fixed η>0 with Kb_r+η<1; this is possible with room to spare in the asserted density range, so the factorial root-cover constraint on every auxiliary prime is valid. The denominator is ≥(η/b_r)log X−O(log log X), while the numerator is O(Q) by the ordinary prime number estimates. Hence |S|=O_{r,K,\delta,c,\eta}(X^{Kb_r+η}), even ignoring the extra log-saving, uniformly in the offset tuple. The critical-value hypothesis permits the monodromy and height argument; no uniform asymptotic in coefficients is claimed beyond fixed r,δ.

## 4. Transfer from owner bank to actual factorial rows
There are O(X^{(r−1)\delta}) possible positive-offset tuples d_2,...,d_r (sign s fixed). Summing the solvable specialization sieve bounds gives at most O(X^{Kb_r+(r−1)\delta+η}) owner primes p in this entire bank. For each such p>X the physical contact rows (n<p, X≤n≤2X, p|n!/c+s) have size O(X^{2/3}): for consecutive contacts separated by gap j≤H, cancellation of the two factorial congruences gives ∏_{i=1}^j(n+i)≡1 modp, a degree-j polynomial with at most j roots modulo p on this interval of distinct residues n<p. Summing j≤H gives O(H²) short gaps, and long gaps number O(X/H); let H≈X^{1/3}. This bounds square contacts as a subset. Thus the solvable branch contributes O(X^{2/3+Kb_r+(r−1)\delta+η}) rows, and adding the earlier unconditional LOTZ nonsolvable theorem proves the claim.

The same proof applies to any fixed owner depth h≥1 with gcd(h,r)=1, replacing p² by p^h and the base-change v=s/z^h. The degree-r irreducibility survives a degree-h Galois base change over the algebraically closed constants by the coprime-degree condition, and it is unramified at nonzero finite critical values for auxiliary primes ℓ>max(r,h). Use the monic F_z(V)=z^{hr}P(V/z^h)−s z^{hr−h} with degree O_{r,h}(1). The exceptional nonsolvable Artin transfer also survives since p ramifies in the prime-degree root field by Newton slope −h/r. Constant bounds may depend on fixed h; no growing h is claimed.

Scope: this is a direct unconditional density-one actual cofactor near-product obstruction for sufficiently many close factors (r can be chosen for each fixed allowed owner height), including the affine branch previously left untreated. It requires at least one solitary critical value, and the small span bound depends on r,K. The criterion does not force a generic squarefree cofactor to admit such a representation and does not resolve fixed-shift Erdős #1102. No priority claim.