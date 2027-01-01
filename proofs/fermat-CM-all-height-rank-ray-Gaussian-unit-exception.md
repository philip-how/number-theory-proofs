# All-height relative CM split-bank gap, with exact Gaussian-unit exceptional classes

31 December 2026. This extends the earlier quadratic rank-bank window to arbitrary prime height, with one explicit Gaussian residue exception. It is an actual owner constraint, not an arbitrary fixed-shift squarefree result.

## Theorem

Fix a positive integer D and let r tend through primes r≡3 mod4. Put n=Dr, and write 2^n+1=T z² with T squarefree. Let p be a native prime of exact base-2 order 2n and even contact depth 2b≥2. In the actual CM construction E:y²=x³−4AT²x, A=2^(n mod4), K=Q(i), use the connected CM field L=K(E[π]) for split p, or L=K(E[p]) for inert p. Here π is a Gaussian prime of norm p at the selected connected place. Write g=g(r) for the least positive quadratic nonresidue modulo r. Consider a distinct good odd rational prime q dividing 2^{2n}−1, with a K-place over q splitting completely in L/K.

For all sufficiently large r (depending only on D), the following hold, with no upper bound on p or q:

* If q is inert in K, then q≥(2r+2)p−1.
* If q is split and p inert, then q≥(√2 p−1)².
* If both are split, let α be the actual CM Frobenius at the splitting K-place, N(α)=q. Then either
  q≥(√(2g p)−1)²,
  or both π and α reduce modulo r to Gaussian units {1,−1,i,−i}. In this exceptional case p,q≥r²+1. More precisely α=1+πβ, with N(β) either 2 or 4 in any exception to the displayed generic bound.

In particular, for a split p whose Gaussian residue is not a unit modulo r, all good odd rank-bank splitting companions at every height satisfy q≥(√(2g p)−1)². The choice of connected prime π and Gaussian associates does not affect this unit-residue condition. On the previously constructed Linnik prime ray one has g(r)≫log r and hence a uniform growing relative gap q/p≫log r, regardless of the absolute height of the actual owner. There is no conclusion that the exceptional residue class is impossible.

## Proof

The exact rank condition gives p≡1 mod 2Dr. Every rank-bank q has base order d_q|2Dr. When r∤d_q, q divides the fixed 2^{2D}−1 (for r sufficiently large not dividing 2D). Such a fixed finite bank cannot split for large p: at split q the congruence α≡1 at the connected CM modulus contradicts |α−1|≤√q+1<√p; at inert q the scalar Frobenius −q cannot be one modulo p. Thus r|d_q and q≡1 mod r for every good q under consideration.

If q is inert, its K-place Frobenius is [−q] (rational trace zero), so splitting implies p|q+1 for either connected type. Set h=(q+1)/p. Since q≡3 mod4 and p odd, h≡0 mod4. Also from p,q≡1 mod r, h≡2 mod r. For r≡3 mod4 the positive solutions satisfy h≡2+2r mod 4r, hence the first bound.

If q is split, its actual Gaussian CM Frobenius α includes the quartic twist choice, but N(α)=q exactly. For inert p, splitting gives α=1+pβ with nonzero β∈Z[i]. Since q and p are odd, N(β) is even by taking norms modulo 2, hence N(β)≥2. The triangle inequality gives q≥(√2 p−1)².

Now let both p and q be split. Splitting gives α=1+πβ for nonzero β∈Z[i]. Write m=N(β), πβ=x+iy with x,y∈Z. The norm identity reads

    q = 1+mp+2x,     mp=x²+y².

Again m is positive even. Reduction modulo r gives 2x≡−m, and hence

    (2y)² ≡ 4m−m²    (mod r).

This identity requires neither a bounded coindex nor any absolute height cutoff. If m≥2g, the triangle inequality immediately gives q≥(√(2g p)−1)². Otherwise put k=m/2<g. For k≥3 both k and k−2 are positive quadratic residues modulo r by minimality of g. But the displayed congruence requires y²≡k(2−k) mod r, which is a nonresidue since −1 is a nonresidue. This is impossible. Therefore m∈{2,4}.

For m=2, β is an associate of 1+i. The preceding norm equations yield x≡−1, y²≡1 mod r, so πβ≡−1±i modulo r. Since the quotient of any two Gaussian integers of norm two of these forms is a Gaussian unit, π reduces to one of these units, and α≡±i. For m=4, β is an associate of 2; x≡−2 and y²≡0 mod r, so πβ≡−2. Hence π also reduces to a Gaussian unit and α≡−1. As r≡3 mod4, reduction is in the field F_{r²}, and the divisions by β are legitimate (r odd). All statements are invariant under Gaussian conjugation and associating π. If a Gaussian prime of rational prime norm reduces to a Gaussian unit, one of its integer coordinates is a multiple of r and is nonzero, since a zero coordinate would give an integer square as its norm. The other coordinate is nonzero as well, proving p,q≥r²+1.

The inert and mixed cases also give at least the generic bound: g≤r−1 and p≥2Dr+1, so 2r+2≥2g and p≥g. The Linnik ray cited in the [log-coindex proof](fermat-CM-log-coindex-Linnik-prime-ray.md) is chosen from primes r≡−1 modulo the primorial supported through a constant multiple of log r, including 8; the positive discriminants of every integer k with k≤C are thus supported with quadratic reciprocity, so all those k are quadratic residues by (D_k/r)=+1. Indeed r−1 modulo a positive real quadratic field discriminant acts as complex conjugation, which is trivial there. Thus g≫log r on that ray, exactly as in the previous pointwise g(r) theorem. This establishes the final bound.

## Actual S-ray consequence and limitation

At the actual depth-two owner (b=1), the [exact Selmer identification](fermat-actual-depth-two-CM-Selmer-class-parity-ray-identification.md) states s_p=r_χ+1 and the rank-bank S-ray dimension equals s_p−r_S. Each K-place failing to split in L has zero ordinary χ-class projection; for good split q this is the faithful-scalar Frobenius criterion.

Consequently if p is nonexceptional and every good distinct rank-bank prime q lies below (√(2g p)−1)², the good bank contributes zero r_S. The fixed bad primes and 2/opposite split place have zero χ-projection by the previously established inertia and Hasse arguments (bad primes of this E arise only at 2 or at T; all odd q|T have nontrivial finite quartic twist inertia). Hence in that case the whole-rank S-ray χ-dimension is exactly s_p. More generally a loss of h dimensions requires at least ceil(h/2) distinct rational rank-bank primes beyond the generic bound, since there are at most two K-places per rational prime. For an even n, s_p is even by the earlier root-sign result, so a nonexceptional native depth-two owner has S-ray dimension at least two unless the rank bank supplies an actual larger split companion. For odd n the parity bound is only s_p≥1.

The Gaussian-unit exceptional class is not excluded: it records a genuine possible congruence at high owner height and implies only p,q≥r²+1, not p≡1 mod r². Outside it we obtain an actual all-height directed relative size restriction on splitting, substantially stronger than the previous absolute q≤r²/5 bound. Neither unrestricted ordinary χ-class rank estimates nor universal exclusion of the exceptional class or of large rank-bank companions is available. No fixed shifting squarefree infinitude follows.
