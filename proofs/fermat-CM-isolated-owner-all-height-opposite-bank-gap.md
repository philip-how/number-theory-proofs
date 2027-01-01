# No Gaussian-unit exception for an isolated actual Fermat square owner

1 January 2027. This combines the actual whole-rank CM S-class criterion, the all-height relative Gaussian rank gap, and the [fixed E1 opposite-sign reduction](factorial-CM-opposite-shift-fixed-reduction-torsion-gap.md). It removes the previous exceptional residue class entirely for the ORIGINAL isolated native square owner, at arbitrary owner and companion heights. It also gives a stronger quadratic threshold for two class-killing K-places. It does not exclude the owner itself.

## Theorem

Fix positive integer D; let r→∞ through primes r≡3 modulo 4, n=Dr. Suppose p is an actual isolated repeated prime of 2^n+1: ord_p(2)=2n, p^{2b}||2^n+1, b≥1, and EVERY other prime divisor of 2^n+1 has valuation one. (In fact the proof only needs that any other repeated prime have odd valuation, hence remain in T.) Write 2^n+1=Tz², n=4k+j, U=2^k,A=2^j, and use the actual E:y²=x³−4AT²x and connected CM field L/K over K=Q(i), with λ=π when p splits and λ=p when inert. Let g=g(r) be the least positive quadratic nonresidue.

Every ordinary χ-class contributor from the full actual rank-bank S, other than the excluded connected p-place, lies over a rational q≠p of good reduction on the opposite bank q|2^n−1. Its K-place must split completely in L/K. For all sufficiently large r, these q satisfy:

* q inert: q≥(2r+2)p−1;
* q split and p split: q≥(√(2g p)−1)²;
* q split and p inert: q≥(√(2g) p−1)².

Furthermore for split p and split q, BOTH K-places over q can contribute only if q≥(√(2g) p−1)². There are NO Gaussian-unit exceptional classes in these statements; all heights are allowed. In the split-q bounds one may replace 2g by max(2g,m_2), with m_2=8 or 16 when q≡5 or 1 modulo 8, respectively. At q≡5 modulo 8, the corresponding Gaussian quotient norm has exact 2-adic valuation three.

In particular on the earlier elementary primorial/Linnik ray, g(r)≫log r. Thus every possible actual rank-bank ordinary class killer grows relative to the isolated owner by a factor ≫log r; at split q for inert p, or at two simultaneously contributing K-places for split p, the floor grows as ≫p² log r.

## Proof

The whole-rank S includes odd rational q≠p dividing (2^n+1)(2^n−1), plus 2 and the opposite split p-place. Its ordinary χ-class projection at a prime vanishes unless its K-place splits completely in L/K, by the faithful scalar decomposition-group argument of the previous actual-owner theorem. At every odd q|T, E has a nontrivial finite quartic twist inertia character (coefficient has valuation two, hence the quadratic nontrivial twist). Its mod-λ action is faithful at odd p, so the prime is not completely split. The q=2 and opposite split p-place have zero ordinary χ projection by the earlier bounded-good-model and Hasse arguments, respectively. Under the isolation hypothesis every odd q≠p on the plus bank belongs to T (the same holds if its valuation is odd). Consequently all good remaining potential contributors necessarily satisfy q|2^n−1.

At every such q, AU⁴≡1 and Tz²≡2. In particular q∤AUzT and

    −4AT² ≡ −16/(Uz)^4 mod q.

Thus over the rational residue field the good E is isomorphic to the single fixed E_1:y²=x³−x by a rational fourth-power scaling; this commutes with the Gaussian CM automorphism. Its Frobenius is therefore exactly that of E_1, not an unknown varying quartic twist.

If q is split rational, write ϖ=1+i, and let α∈Z[i] denote the actual Gaussian Frobenius at the chosen K-place, Nα=q. The group E_1[ϖ³] is rational over F_q: it consists of the four rational 2-torsion points and the four halves of (0,0), whose coordinates are (i,±(1−i)) and (−i,±(1+i)). This follows from [ϖ] kernel {O,(0,0)} and [ϖ³] being a unit multiple of [2][ϖ], or directly the order-eight group. Hence ϖ³|α−1. If q≡1 mod8, then √2∈F_q, and the four halves of (1,0) have x=1±√2 and y=±√2(1±√2); their i-transforms are the halves of (−1,0). Together these give all E_1[4] rational, so ϖ⁴|α−1. If q≡5 mod8, those x-coordinates are not rational and ϖ⁴∤α−1, exactly. The CM action on the coprime-to-q 2-power torsion is the usual rank-one Gaussian module (equivalently lift the étale torsion to characteristic zero). Thus v_2(N(α−1))≥3 always, ≥4 in the first case, and exactly 3 in the second. These elementary torsion facts are identical to the independently factorial opposite-bank result.

We now use the actual ranks. Since p native, p≡1 modulo 2Dr. Every opposite-bank q has d_q=ord_q2|Dr. If r∤d_q then q belongs to the fixed finite factor bank 2^D−1 (for r large prime not dividing D). Such q cannot split in L for growing p by the Gaussian norm estimate at split q or fixed scalar Frobenius at inert q. Thus q≡1 mod r whenever it can contribute.

If q inert, its K-Frobenius is −q (trace zero). Complete splitting forces p|q+1. Putting h=(q+1)/p, the congruences q≡3 mod4, p odd give 4|h, and p,q≡1 mod r give h≡2 mod r. The smallest positive h satisfying these for r≡3 mod4 is 2+2r, giving the inert bound.

For split q, complete splitting gives α=1+δβ, where δ=π if p split or δ=p if p inert. Since δ has odd norm, m=Nβ is divisible by m_2 from the 2-torsion computation; in particular m≥8. If p is split and BOTH K-places over q split, then π divides both α−1 and its conjugate, hence p divides α−1; in this case we may again use δ=p.

Write w=δβ=x+iy and τ=Nδ, so τ=p or p². In either case τ≡1 modr. The norm identities are q=1+τm+2x and x²+y²=τm. Consequently

    y² ≡ m−m²/4 ≡ (m/2)(2−m/2) mod r.

If m/2<g(r), then m/2≥4 so m/2 and m/2−2 are positive integers smaller than g(r), hence both nonzero quadratic residues. Their product times −1 is a nonresidue because r≡3 mod4, contradicting the displayed square. Thus m≥2g(r), as well as m≥m_2. The triangle inequality gives q=Nα≥(√(τ max(2g,m_2))−1)². This simultaneously proves all split-q assertions, with no height or Gaussian residue exceptions. The old m=2,4 escape cases cannot arise here because of the fixed opposite E_1 local torsion.

The primorial/Linnik ray r≡−1 modulo 8 and every odd prime ≤C, with log r≍C, gives g(r)>C by the earlier quadratic reciprocity argument. Every lower bound above is then at least a growing logarithmic relative factor, and quadratic times that factor in the stated mixed/both-place cases.

## Exact depth-two S-ray consequence

At b=1 the exact Selmer comparison is s_p=rχ+1, and the full actual S-ray χ-dimension equals s_p−r_S, where r_S is the ordinary class dimension killed by S. For even n, s_p≥2 and even by the earlier deterministic root sign. Thus every hypothesized isolated depth-two owner along this prime ray retains at least two S-ray dimensions unless a genuine good actual prime on 2^n−1 satisfies the stated logarithmic relative gap. More generally loss of h ordinary dimensions requires at least h distinct rational contributing primes if all lie below (√(2g)p−1)², because a split rational prime below that floor contributes at most one K-place orbit; without a height restriction at least ceil(h/2) are required. At higher depths the previous S-class and all-depth tower results likewise restrict eligible ordinary contributors, without a universal class-rank upper bound.

This is stronger than the preceding generic Gaussian residue exception theorem specifically on the arbitrary isolated native even-depth owner, the unresolved fixed-shift obstruction. It supplies no contradiction when large opposite-bank contributors exist, and no bound establishing a universal small S-class or S-ray dimension. Therefore fixed +1 squarefree infinitude and arbitrary isolated owner exclusion remain open.
