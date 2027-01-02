# Smooth predecessors among completely split primes: an abelian-subgroup-index sieve

This source-based refinement uses the classical Chebotarev Bombieri–Vinogradov theorem and the dimension-one upper linear sieve, not the prime-predecessor PD theorem. In many nonabelian fields it improves the earlier commutator-size threshold. It is a fixed-field palette theorem, not squarefree infinitude or an unrestricted square-owner exclusion.

## Theorem

Let K/Q be a fixed finite Galois extension, G its Galois group, E its maximal abelian subfield, D'=[K:E], and a the least index of an abelian subgroup of G. Put

    α = 1/max(2,a−2),     θ_0 = 1−α(1−exp(−1/2)).

For every fixed θ>θ_0 (θ<1), there are ≫_{K,θ} X/log X primes q in (X,2X] that split completely in K and have P⁺(q−1)≤X^θ.

In fact choose an even fixed M divisible by every rational prime ramifying in K and with E⊂Q(ζ_M). Among the split primes q≡1 (mod M), the upper relative proportion with P⁺(q−1)>X^θ is at most

    2 log[α/(α−(1−θ))].                                     (1)

The strict positive-density conclusion follows when this is less than one. The same result with α=1/2 follows assuming Dedekind GRH for the requisite cyclotomic composita, with no subgroup-index restriction. In particular θ> (1+e^(−1/2))/2 = 0.8032653298... suffices for all G having an abelian subgroup of index ≤4, unconditionally, and for every fixed G under GRH. This is a different mechanism from the fixed-one-progression PD bound θ>exp(−1/D'); take the smaller of the two thresholds when both inputs are used.

## 1. Analytic input and prime universe

Use the Chebotarev Bombieri–Vinogradov theorem of M. Ram Murty and V. Kumar Murty, “A variant of the Bombieri–Vinogradov theorem”, in *Number Theory* (Montreal, 1985), CMS Conf. Proc. 7 (1987). The applicable abelian-subgroup level is stated and used explicitly in D. Goldfeld, A. Lubotzky, L. Pyber, *Counting congruence subgroups*, §5, especially (5.1)–(5.2) and the identity-class specialization at Theorem 5.3:
https://www.math.columbia.edu/~goldfeld/Goldfeld-Lubotzky-Pyber.pdf
We use only moduli coprime to the ramified primes of the fixed extension. For a fixed finite Galois L/Q whose Galois group has an abelian subgroup of index ≤a, and for every A>0 and fixed α'<α, the following suffices:
    
    Σ_(r≤X^α', gcd(r,disc L)=1) |E_L(X,r)| ≪_(L,A,α') X/log^A X,     (2)
    E_L(X,r) = #{X<q≤2X: q splits in L, q≡1 mod r}
                     − [π(2X)−π(X)]/([L:Q] φ(r)).
    
For the explicit coprime-discriminant formulation, see also A. Vatwani and P.-J. Wong, *Patterns of primes in Chebotarev sets*, §4 (https://www-math.nsysu.edu.tw/~pjwong/stuff/chebotarevprimes.pdf). The prime-count version of the theorem gives (2) after subtracting the two endpoints. For these restricted moduli L∩Q(ζ_r)=Q, as a nontrivial number field cannot be unramified at all finite rational primes. The same input at α'<1/2 under Dedekind GRH follows even from the pointwise prime-ideal-theorem estimate for split primes in L Q(ζ_r), normalized by degree:
E=O_L(√X log^O(1)(Xr)); its logarithmic root discriminant is O_L(log(2r)). Or use the GRH part of the same stated theorem.

Write Y=π(2X)−π(X)∼X/log X. The number of split q≡1 mod M is Y/(D' φ(M))+o(Y) by fixed-field Chebotarev, since K∩Q(ζ_M)=E.

## 2. Unique large factor and fixed bad part

Write δ=1−θ, so 0<δ<α and θ>1/2 in the claimed range. A nonsmooth predecessor has unique prime ℓ>X^θ with q−1=mℓ, 1≤m≤B=2X^δ. For X large, ℓ is coprime M, so M|m. Write m=m0 k with m0 supported on the primes of M and (k,M)=1. The M-supported part of q−1 is exactly m0.

For a fixed integer J≥1, discard q for which v_p(q−1)≥v_p(M)+J for some p|M. By fixed Chebotarev applied to K Q(ζ_(Mp^J)), their relative upper proportion in the prime universe is at most Σ_(p|M)p^(−J). The retained m0 therefore run over a finite list of fixed positive integers.

Fix m0 from this list and m=m0 k (k coprime M). For d squarefree, coprime M, define A_{m,d} to count split primes q in the dyad, q≡1 mod md, with their M-supported part exactly m0. Exact valuations are imposed by inclusion-exclusion over e|rad M:

    A_{m,d} = Σ_(e|rad M) μ(e) #{X<q≤2X: split in L_e=K Q(ζ_(m0 e)),
                                              q≡1 mod kd}.           (3)

Here L_e is fixed for this m0. The intersection K∩Q(ζ_(m0 e)) equals E, because M|m0. Hence [L_e:Q]=D' φ(m0 e). Its ramification is supported on M. Its Galois group embeds in G×Gal(Q(ζ_(m0e))/Q) and projects onto G; the inverse image of an abelian subgroup of G is itself abelian, with the same index. Thus (2) holds for every such L_e with the original exponent α.

Replace each count in (3) by the main term of (2). Since φ(m0e)=e φ(m0) for e|rad M, this gives

    A_{m,d} = X_m g_m(d) + r_{m,d},
    X_m = Y/(D' φ(m)) · φ(M)/M,
    g_m(d)=φ(k)/φ(kd).

For squarefree d with (d,M)=1, g_m is multiplicative, and for p∤M one has g_m(p)=1/p if p|k and 1/(p−1) otherwise.

## 3. Variable sieve levels and weighted remainder

Fix α'<α with δ<α'. For each m≤B set R_m=X^α'/m (using integer floors harmlessly), z_m=√R_m. Then R_m grows at least as a positive power of X uniformly over the range, and ℓ>X^θ>z_m. Sieve on integers (q−1)/m for p<z_m, p∤M, inside the set counted by A_{m,1}. All actual large-prime ℓ survive this sieve.

The dimension-one upper linear sieve at s=log R_m/log z_m=2 gives

    S_m ≤ X_m V_m(z_m)(e^γ+o(1)) + Σ_(d≤R_m, d squarefree,(d,M)=1)|r_{m,d}|,
    V_m(z)=∏_(p<z,p∤M)(1−g_m(p)).

The o(1) is uniform in m: the dimension-one product condition follows with absolute constants (depending at most on fixed M) from g_m(p)≤1/(p−1) for p∤M and Mertens's product; the β-sieve upper weights are bounded by 1. The standard upper function is F(2)=e^γ. The constant M being even removes the degenerate p=2 factor. For p∤m, the quotient of (1−g_m(p)) by (1−1/p) is 1−1/(p−1)^2; for p|m it is one. Thus uniformly,

    V_m(z_m)=(1+o(1)) e^(−γ)/log z_m · M/φ(M) · C(m),
    C(m)=∏_(p∤m)(1−1/(p−1)^2),

because the omitted infinite-product tail for p≥z_m is uniformly 1+o(1). Fixed omitted primes p|M contribute precisely M/φ(M), cancelling the exact-valuation factor in X_m. Consequently the main term is

    (2+o(1)) Y/(D' φ(m)) · C(m)/log R_m.                      (4)

The remainders summed over m are o(Y). Indeed kd ≤ md ≤ X^α'. For each fixed m0,e, an integer r=kd has at most τ(r) decompositions. Thus the absolute summed remainder is at most
    Σ_(e|rad M) Σ_(r≤X^α', gcd(r,M)=1) τ(r)|E_(L_e)(X,r)|.
By Cauchy–Schwarz, (2) with arbitrarily large A, and the trivial arithmetic-progression count |E|≪_L X/φ(r) for r≤X^α' (<X), this is o(X/log X): the second weighted sum is O(X Σ_(r≤X^α') τ(r)^2/φ(r))=O(X log^O(1) X). The latter follows by an Euler-product estimate, since the prime-power terms of τ²/φ are O(1/p) on the first layer and O(j²/p^j) thereafter. Sum over the fixed finite possibilities for m0. No uniformity in the number field L_e is needed.

## 4. Exact harmonic normalization

We may bound (4) by summing over all m divisible by M, m≤B, since all its terms are nonnegative. The key elementary identity is

    H(B) := φ(M) Σ_(M|m≤B) C(m)/φ(m) = log(B/M)+O_M(1).

To see it, put m=Mk. As M is even,
    φ(M) C(Mk)/φ(Mk)
       = C(M)/k ∏_(p|k,p∤M) (p−1)/(p−2)
       = C(M)/k Σ_(d|k,(d,M)=1) μ²(d) ∏_(p|d) 1/(p−2).
    
Call the last multiplicative divisor coefficient b_d. Both Σ_d b_d/d and Σ_d b_d log d/d converge, and

    Σ_d b_d/d=∏_(p∤M)(1+1/[p(p−2)])=1/C(M).

Summing over k≤B/M with the elementary harmonic sum proves H(B)=log(B/M)+O_M(1), including the vanishing tail error (bounded by Σ_{d>B/M} b_d log d/d).

The variable denominator in (4) now pays only

    Σ_(M|m≤B) φ(M) C(m)/(φ(m) log R_m)
      = ∫_0^δ du/(α'−u) + o(1)
      = log[α'/(α'−δ)]+o(1).

This follows by Abel summation from H(t)=log t+O_M(1) for t≥M, since log R_m=α' log X−log m is bounded below by (α'−δ+o(1)) log X, and log B=(δ+o(1))log X. In particular, the varying sieve level improves on replacing every log R_m by its worst value.

## 5. Conclusion and applications

Divide the sum of (4) and its o(Y) error by the prime-universe size Y/(D' φ(M))+o(Y). Add the fixed discarded bad-prime-power mass from §2. The resulting limsup is at most

    2 log[α'/(α'−δ)] + Σ_(p|M) p^(−J).

First let J→∞ (each J used only finitely many fixed fields), then α'→α. This proves (1). A positive complement follows exactly if δ<α(1−e^(−1/2)).

For every θ above the threshold, the palette entropy and the LCM bound from the earlier smooth split-prime palette proof apply verbatim: log lcm(q−1)≪X^θ over the selected dyad, while its cardinality is ≫X/log X. Thus the earlier quadratic/arithmetical kernel sieve for the stated fixed algebraic recurrences can use any exponent γ<1/θ (or the appropriate earlier higher-power expression). In large dihedral or related groups the abelian subgroup index bound can be much stronger than direct subtraction by the commutator size. This neither gives arbitrary small θ nor shows all actual primitive square owners absent.

No claim of new Lean formalization or human peer review.