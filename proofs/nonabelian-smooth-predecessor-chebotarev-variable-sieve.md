# Smooth shifted primes in Chebotarev classes: abelian-subgroup-index distribution

This source-based refinement uses the classical Chebotarev Bombieri–Vinogradov theorem, not the prime-predecessor PD theorem. **The strongest fixed-field threshold is in §7:** for a class met by an abelian subgroup of index a, let α=1/max(2,a−2). Positive proportions of primes in every compatible fixed progression have all h prescribed shifted values q−s_i simultaneously X^θ_i-smooth whenever Σ_i(1−θ_i)<α. In particular θ>1−α for one shift and θ>1−α/2 for two. The earlier variable upper sieve in §§1–6 also gives explicit relative upper bounds for nonsmoothness. These are palette theorems, not squarefree infinitude or an unrestricted square-owner exclusion.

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

## 6. General compatible Chebotarev classes and simultaneous shifted smoothness

There is a useful strengthening when an abelian subgroup H⊂G meets a chosen conjugacy class C. Put a_C=[G:H] (minimize over such H if desired), α_C=1/max(2,a_C−2). Let s_1,…,s_h be fixed distinct nonzero integers, and choose a fixed even M containing all ramified primes of K, all prime divisors of the s_i, and the conductor of E. Choose a reduced residue u modulo M whose cyclotomic action on E agrees with C. In the prime universe of q with Frobenius C in K and q≡u mod M, assume 0<δ_i=1−θ_i<α_C, θ_i>1/2. Then

    limsup relative proportion of q for which some P⁺(q−s_i)>X^θ_i
       ≤ Σ_i 2 log[α_C/(α_C−δ_i)].                          (5)

In particular, if θ_i=θ for all i, a positive lower proportion simultaneously has all q−s_i smooth whenever

    θ>1−α_C(1−exp(−1/(2h))).

As before α_C can be replaced by 1/2 under the relevant Dedekind GRH. This assertion uses no prime-predecessor PD input.

Proof. Consider one s, write q−s=mℓ with prime ℓ>X^θ, unique for sufficiently large X, m≤B=3X^δ. By the choice of M and the largeness of ℓ, the M-supported part m0 of m equals the M-supported part of q−s exactly. It need not be a multiple of M in this generalization. For each p|M put h_p=v_p(M). If u≢s mod p^{h_p}, its valuation t_p=v_p(u−s)<h_p is fixed. If u≡s mod p^{h_p}, then in this prime universe the conditional mass for v_p(q−s)=j≥h_p is precisely

    w_p(j)=(1−1/p) p^{h_p−j},

by fixed Chebotarev in the cyclotomic compositum with modulus enlarged at p, subtracting consecutive valuations. The forced valuation case has weight 1 at t_p. The joint weights w(m0)=∏_{p|M} w_p(v_p(m0)) sum to 1. This follows directly from CRT and the consistent Frobenius lifts, which have equal class size |C| for each admissible cyclotomic action. To be explicit: Galois(K Q(ζ_N)/Q), for M|N, is the fiber product of G and Gal(Q(ζ_N)/Q) over Gal(E/Q). Each pair (σ, v) compatible over E exists, and conjugation acts only on σ; the pairs with σ∈C form one conjugacy class with cardinal |C|. Hence each compatible reduced v mod N has density |C|/(D' φ(N)). Discard the tail v_p(q−s)≥h_p+J in the unforced cases; its relative limsup is bounded by Σ_{p|M} p^(−J). This leaves finitely many m0.

Fix one m0, write m=m0 k with (k,M)=1, and sieve d squarefree coprime M. Count q of class C with q≡u mod M, exact M-supported valuation m0 and q≡s mod kd. For the forced valuations no additional condition is necessary. For the others impose q≡s mod p^{j} and exclude q≡s mod p^{j+1} by inclusion-exclusion over their fixed finite set of primes. All resulting terms have a fixed congruence condition modulo N with M|N supported on M, and the Chebotarev class (C, v) in L=K Q(ζ_N) for the compatible residue v; incompatible terms are absent. The congruence q≡s mod kd is reduced because gcd(kd,M)=1 and all prime divisors of s divide M. The class (C,v) meets the preimage of H, which is abelian of index a_C, so the full Murty-Murty abelian-subgroup version of (2) applies with α_C. (The hypothesis that the abelian subgroup meets the class is exactly the group-theoretic hypothesis in the source (5.2).) This is the only change to the analytic input from §1.

Write Y_C=Y |C|/(D' φ(M)). The main count for the exact m0 conditions and arbitrary d is

    X_m g_k(d)=Y_C w(m0)/φ(kd),    X_m=Y_C w(m0)/φ(k).

The same variable level R_m=X^α'/m and z_m=√R_m for δ<α'<α_C gives the identical weighted BV error o(Y). The local factor now has C(Mk), not C(m), because the sieve deliberately omits all primes of M whether or not they divide m0. Thus the relative main term per m=m0 k is

    (2+o(1)) w(m0) · M/φ(M) · C(Mk)/(φ(k) log R_m).

Here k is coprime M. The harmonic analogue of §4 is

    Σ_(k≤t,(k,M)=1) C(Mk)/φ(k)=(φ(M)/M) log t+O_M(1).

Indeed the same divisor coefficient b_d applies, and the inner harmonic sum now has (j,M)=1; by fixed inclusion-exclusion this inner sum is (φ(M)/M) log T+O_M(1). The product sum C(M)Σ b_d/d=1 as before. Abel summation over k≤B/m0 for fixed m0 yields the main factor 2w(m0) log[α'/(α'−δ)]+o(1). Sum the finite w(m0)≤1; then let J→∞ and α'→α_C. This proves the bound for one fixed s; sum the upper bounds for the h shifts to obtain (5).

An important special case is a Frobenius conjugacy class consisting of involutions (order exactly two), using s_1=1,s_2=−1. Every q in the surviving palette has P⁺(q²−1)≤X^θ, and the field residue degrees are exactly two. The same elementary LCM argument gives

    log lcm_(q in palette)(q²−1)≪X^θ,

since q²−1≤4X² and all prime bases are ≤X^θ. Thus reduction of fixed algebraic roots to F_(q²) provides the same period-freezing entropy as split primes, even for a prescribed nonsplit involution. In particular, if an abelian subgroup of index at most 4 meets that class, then θ>(1+exp(−1/4))/2=0.8894003915... suffices unconditionally. No assertion is made for arbitrary higher residue degrees, whose cyclotomic polynomial factors are not covered by the linear-shift sieve.

## 7. Stronger cutoff by medium prime factors: no upper sieve needed

The following short direct method improves the *positive-density* threshold of the upper sieve for every fixed number of shifts. Keep the class C, abelian-subgroup index a_C, fixed compatible (u,M), shifts s_i and level α_C of §6. Let δ_i=1−θ_i>0 and suppose

    Σ_(i=1)^h δ_i < α_C.

Then there are ≫_{K,C,M,u,s_i,θ_i} X/log X primes q in that universe with P⁺(q−s_i)≤X^θ_i simultaneously for all i. In fact the same result holds whenever this prime universe has a level of distribution α_C≤1/2 in coprime moduli. Under the named Dedekind GRH one may take α_C=1/2 for any fixed class. The bound is stronger than §6's equal-cutoff threshold and than §1 for one shift, although it does not give the numerical upper nonsmooth proportion (1) in all its parameter range.

Choose ε>0 small enough that Σ_i(δ_i+2ε)<α'<α_C for some α', and δ_i+2ε<θ_i for each i; this is possible because δ_i<α_C≤1/2. For each shift use the prime interval

    I_i=(X^(δ_i+ε), X^(δ_i+2ε)].

For an ordered tuple of pairwise distinct primes ℓ_i∈I_i, require ℓ_i | q−s_i. For sufficiently large X, all ℓ_i are coprime M and to s_i. By CRT these requirements define a single reduced residue modulo r=∏_i ℓ_i≤X^α'. The prime universe is a Chebotarev class in fixed K Q(ζ_M), so the same Murty–Murty distribution estimate applies. The main term of the tuple count is

    Y_C · Σ_(ordered distinct ℓ_i∈I_i) ∏_i 1/(ℓ_i−1)
         = (c+o(1))Y_C,     c=∏_i log[(δ_i+2ε)/(δ_i+ε)]>0.

The equal-prime tuples omitted from the product contribute o(1), by Σ_{ℓ≥min I_i}1/(ℓ−1)^2=o(1). The actual summed error is o(Y_C) by the level α' estimate (each r has at most h! tuples, and the relevant residues are among the reduced residue max in BV). Thus the tuple count has positive dyadic mass.

Every q is counted at most O_{h,δ_i,ε}(1) times: an integer q−s_i≤3X has at most (log(3X))/((δ_i+ε)log X) prime factors ≥X^(δ_i+ε). Each q counted has a factor ℓ_i of q−s_i with X^(δ_i+ε)<ℓ_i<X^θ_i, so every distinct factor is at most (q−s_i)/ℓ_i≤3X^(1−δ_i−ε)<X^θ_i. A repeat of ℓ_i causes no issue. This proves the assertion.

For split primes and one shift, θ>1−α replaces the earlier upper-sieve positive-density threshold. For h=2, choose s_1=1, s_2=−1: a palette of any prescribed compatible Frobenius involution has q²−1 smooth at every θ>1−α_C/2. Where α_C=1/2, all such cyclic period palettes work for θ>3/4. The LCM and kernel entropy applications in §6 follow with this improved constant.

A related single-shift upper mass bound is also immediate. In the prime universe the mean of Σ_{X^ε<ℓ≤X^β,ℓ|q−s} logℓ/log X tends to β−ε for any β<α_C, by the same BV input with bounded (or logarithmic) weights. This is a submass of log(q−s)/log X. If P⁺(q−s)>X^θ with θ>β, the missing mass is ≥θ+o(1). Hence the relative upper nonsmooth proportion is at most (1−α_C)/θ for θ>α_C, by letting ε→0, β→α_C. The medium-factor argument supplies positive density without needing any moment interpretation. For single θ, take the stronger of this numerical bound, the variable-sieve bound when applicable, and the fixed-one-progression PD subtraction bound where compatible.

## 8. Uniform moving-field palette under Dedekind GRH, including involutions

Here is a separate conditional extension that permits the number field and its cyclotomic conductor to move with X. It uses the classical GRH prime ideal theorem only, with normalized degree. In this section GRH is an explicit hypothesis for all Dedekind zeta functions used.

For every sufficiently large X let K=K_X be finite Galois over Q, E its maximal abelian subfield, D'=[K:E], and M an even integer with E⊂Q(ζ_M). Suppose the following upper exponents (and exact modulus exponent) hold uniformly:
    
    D'≤X^(ν+o(1)),       log rd(K)≤X^(η+o(1)),
    M=X^(μ+o(1)),       ν,η,μ≥0,      ν+η+μ<1/2.
    
Here rd(K)=|disc(K)|^(1/[K:Q]). Let C be the identity Frobenius class or any class of involutions in Gal(K/Q), allowed to move. Take u modulo M with u²≡1 mod M, gcd(u,M)=1, compatible with the action of C on E. In the prime universe q∼X of class C and q≡u mod M, write
   
    Y_{C,u}=|C| [π(2X)−π(X)]/(D' φ(M)).
    
Then under GRH its size is (1+o(1))Y_{C,u}. For a subset of signs s_i∈{1,−1}, set g_i=gcd(M,u−s_i) and let g_i=X^(μ_i+o(1)); a uniform version uses the actual exponents log g_i/log X in the strict margin below rather than assuming limits. Fix 0<δ_i=1−θ_i<1/2. If

    Σ_i max(δ_i−μ_i,0) < 1/2−ν−μ−η,                         (6)

a positive relative proportion, with uniform positive lower bound under a fixed strict margin, has every P⁺(q−s_i)≤X^θ_i. Its cardinality is at least X^(1−ν−μ−o(1)).

For split primes and u=1, one sign s=1 has μ_i=μ. Hence θ>1/2+ν+η suffices (if δ≤μ, (6) is automatic). In particular there is a θ<1−ν−μ satisfying this whenever 2ν+μ+η<1/2. This permits the same period-freezing entropy with a moving splitting field as long as the polynomial palette exponent and smoothness exponent remain separated. For two signs, the forced divisor g_i reduces the amount of medium-prime mass that needs to be supplied for each. For the involution class with both signs, the LCM of the q²−1 periods has log ≪X^max(θ_i).

### Uniform GRH count

For any finite Galois L/Q, the prime ideal theorem under GRH, divided by [L:Q], counts completely split rational primes in the dyad with the main term Y/[L:Q] and absolute error

    O(√X (1+log rd(L)+log X) log^O(1) X).                   (7)

To see the normalization, the standard GRH prime ideal error has factor log |disc L|+[L:Q]log X; division by degree replaces it by log rd(L)+log X. Higher-residue-degree prime ideals and prime powers, after this normalization, contribute O(√X log^O(1)X). For rational primes ramified in L, one has log rad(disc L)≤2 log rd(L): in a Galois extension each ramified prime has discriminant exponent at least [L:Q](1−1/e)≥[L:Q]/2. Thus these terms, even when discarded from a subfield count, are harmless at the scale (7). The main term can be written using Li or Y since rational GRH gives their difference O(√X log^O(1)X).

For a class of involutions C_L, choose σ∈C_L, and F=L^<σ>. Its root discriminant is at most rd(L). For an unramified rational prime, the number of degree-one primes above it in F is the number of Frobenius-fixed cosets in Gal(L/Q)/<σ>. Dividing by [F:Q], this is 1 for the identity, 1/|C_L| for Frobenius in C_L (because the fixed-coset count is |Cent(σ)|/2), and zero for every other class. Subtract the normalized degree-one count in L itself. The resulting quantity counts C_L primes divided by |C_L|. Applying the same GRH prime ideal theorem to F and L therefore gives

    π_{C_L}(X,2X)/|C_L| = Y/[L:Q] + O(√X(1+log rd(L)+log X)log^O(1)X).

This covers moving degrees and noncentral involutions without any Artin-holomorphy assumption, as an immediate consequence of GRH for these two Dedekind zeta functions.

### Moving tuple proof

Put L=K Q(ζ_M). The class with K-component C and cyclotomic component u is one class of size |C| in L, identity or involution; [L:Q]=D'φ(M). This proves the asserted universe size because (7) divided by the normalized main term is X^(ν+μ+η−1/2+o(1))=o(1).

Choose ε>0 small enough for a fixed margin in (6), and b<1/2−ν−μ−η with Σ_i(max(δ_i−μ_i,0)+2ε)<b. Use medium prime intervals with endpoints X^(max(δ_i−μ_i,0)+ε) and X^(max(δ_i−μ_i,0)+2ε); choose ε also so that every endpoint exponent is <θ_i. Require pairwise distinct ℓ_i outside M. There are only O_{μ,ε}(1) prime divisors of M in these intervals, since every such prime is ≥X^ε; their removed reciprocal sums are o(1). As before, equal primes contribute o(1). The tuple reciprocal main constant is bounded below under a fixed strict margin (and fixed number of signs).

For tuple product r, combine q≡u mod M with q≡s_i mod ℓ_i. In K Q(ζ_{Mr}), the resulting class lifts C with cyclotomic component of order at most two, since u²=1 and s_i=±1. It is still an identity or involution class of cardinal |C|. The degree is D'φ(M)φ(r). The logarithmic root discriminant is at most log rd(K)+log(Mr), using the compositum discriminant inequality for root discriminants and the cyclotomic bound. Hence (7) gives each tuple main term Y_{C,u}/φ(r) and error |C| X^(1/2+η+o(1)). There are O(X^(b+o(1))) tuples (each r≤X^b has at most h! decompositions), so their summed error relative to Y_{C,u} is X^(b+ν+μ+η−1/2+o(1))=o(1). Consequently a positive relative fraction of q has all the required ℓ_i, by the same bounded-multiplicity argument as §7 (now all ℓ_i>X^ε).

For each such q the product g_i ℓ_i divides q−s_i, is >X^(δ_i+ε+o(1)), and all its prime factors are below X^θ_i because g_i≤M=X^(μ+o(1)) with μ<1/2<θ_i and the chosen ℓ_i exponent is less than θ_i. The remainder is ≤3X/(g_i ℓ_i)<X^θ_i. This proves uniform simultaneous smoothness. Taking the maximum θ across both signs bounds every prime factor of q²−1, and the LCM argument in §6 is unchanged.

In the special split one-sign setting the moving analogue of §7's logarithmic mass inequality also gives upper relative nonsmooth proportion (1/2+ν+η)/θ for θ>1/2. Indeed all q−1 contain M (mass μ+o(1)), and the expected distinct-prime log mass from ℓ∤M, ℓ≤X^β, is β+o(1) for β<1/2−ν−μ−η. This follows from (7) summing over moduli Mℓ as above. The omission Σ_{ℓ|M} logℓ/(ℓ−1)=O(loglog(3M))=o(logX): split at (log(3M))², use the prime harmonic log bound below, and bound the tail by log M divided by the cutoff. Let β approach its level; apply the missing-mass argument with all factors of M below X^θ. This gives the same stronger one-shift threshold directly.

The uniform moving-field assertions in this section are conditional on GRH and do not use the fixed-field unconditional constants as though uniform in moving fields. They are not a resolution of the remaining arbitrary-owner tail.