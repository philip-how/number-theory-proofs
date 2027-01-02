# All polynomial prime-owner heights: exclude small odd Pell indices by averaged Artin prime sums

2 January 2027. AI-assisted proof note. Unconditional, subject to the explicitly named Lemke Oliver–Smith averaged Chebotarev theorem (arXiv:2405.08383). Unlike the preceding ordinary rational trace sieve, the owner cap may be ANY fixed polynomial power of n. The excluded odd index prime may grow as (loglog n)^a for any fixed a<1/2. This is a genuine restriction on one actual erased-factor cofactor, not generic isolated-owner rarity or squarefree infinity.

## 1. Statement

Fix integer c≠0, even integer h≥2, A,B>0, 0≤β<1, and 0<a<1/2. For each dyad n∈[X,2X] let S_X be any prescribed menu of signed integers |s|≤X^B, |S_X|≤X^β. For actual exterior PRIME P>n with P≤X^A, P^h|(n!+c), put T=(n!+c)/P^h and E=T+s+sqrt((T+s)^2−1). For all sufficiently large X, T+s>1. The index m of E in the positive norm-one unit subgroup cannot have any odd prime divisor ell∤h with

    ell <= (loglog X)^a,

outside X^(β+o(1)) physical rows, simultaneously every indicated P,s. For a fixed finite menu of odd ell∤h (instead of the growing cutoff), exceptional row count is O_(c,h,A,B,ell)(X^β (log X)^C).

For h a power of two (in particular h=2), this excludes all small odd prime index factors. Combining the separately audited unrestricted affine-square theorem (the square root trace would make 2T+2(s±1) an exact square) excludes even roots at every polynomial P and s height outside polylogarithmically many rows. Thus on density-one rows any remaining nonprimitive E in the full integral unit group must have an odd index prime > (loglog X)^a, whereas the earlier unconditional Bugeaud–Laurent bound gives m << log²X (loglogX)^2. No claim that the remaining interval is empty.

## 2. Trace field, faithful permutation character and actual local roots

Suppose such an ell divides m. For the integer trace k of the positive norm-one ellth root of E, using C_ell(z+z^-1)=z^ell+z^-ell, the actual equation is

    C_ell(k)=2T+2s,   G(Y)=C_ell(Y)-2t,   t=s+c/P^h.

C_ell is monic integral degree ell and has zero constant term for odd ell. Because P>n>ell and P∤2c, the P-adic Newton polygon of G is the single slope h/ell: its constant coefficient −2t has valuation −h, all other coefficients are integral, and leading coefficient 1. As ell∤h, all roots have valuation −h/ell and every monic Q_P factor has degree divisible by ell (its constant coefficient valuation is minus h times its degree divided by ell). Thus G is irreducible and its degree-ell root field is totally ramified at P. This implies P ramifies in the splitting field L0 of G.

Set gamma=t+sqrt(t²−1), F0=Q(gamma,ζ_ell), L=F0(gamma^(1/ell)). The rational trace 2t is not an integer (P^h>2|c|), so gamma≠±1 and is not a root of unity. As in the earlier conditional high-owner proof, beta0=P^h gamma solves a monic integer quadratic whose reduction at P has two distinct roots 0 and 2c; in either local branch gamma has valuation ±h. The cyclotomic extension at P≠ell is unramified, so gamma is not an ellth power in F0. Therefore Gal(L/F0) is cyclic of order ell. L/Q is Galois since gamma conjugates are itself/inverse and ζ_ell is present. All trace roots are labeled

    k_j=ζ_ell^j gamma^(1/ell)+ζ_ell^(-j) gamma^(-1/ell), j in F_ell.

They are distinct because G is irreducible in characteristic zero, or directly because gamma not a root of unity. The translation subgroup N=Gal(L/F0) acts regularly on them; any automorphism acts by an affine permutation j↦±a j±b, since it sends ζ_ell to ζ_ell^a and the gamma radical to ζ_ell^b times itself or its inverse. Hence G0=Gal(L0/Q) embeds as a transitive subgroup of AGL(1,ell), and contains the injective translation subgroup of order ell. Denote it also by N; it is normal.

Let χ be the permutation character of G0 on the ell roots minus the trivial character. Every irreducible constituent of χ is faithful: restriction to N is the regular character minus the trivial one, so none of its constituents is trivial on N. The kernel K of any such constituent is normal with K∩N={1} (N prime order). Then [K,N] is contained in their intersection, so K centralizes N. In the prime affine group the centralizer of N is N itself. Thus K={1}.

The discriminant of the integral polynomial P^h G has log size O(ell(ell+log X)) by the monic trace recurrence coefficient bound exp(O(ell)), polynomial heights P,s, and the standard Mahler discriminant bound. Discard rational primes dividing this nonzero discriminant or its leading coefficient, 2c ell, or disc F0. At every remaining rational q≤X≤n the ACTUAL congruence C_ell(k)=2T+2s gives a root of G mod q, since P is a q-unit and q|n!. Hence G0 Frobenius fixes at least one root, and χ(q) is nonnegative. For every such q splitting completely in F0, Frobenius in L belongs to the regular translation group Gal(L/F0) (L unramified at q≠P,ell where gamma is a unit); having a fixed trace root forces the identity. All ell roots then occur, giving χ(q)=ell−1. This is a deterministic local condition, not an assumed distribution of factorial residues.

## 3. Explicit discriminant cap

As in the prior conditional proof, beta0 integral with polynomial quadratic coefficient height gives log |disc Q(gamma)|=O(log X) (zero if rational); the compositum inequality with Q(ζ_ell) gives

    [F0:Q]<=2(ell−1),
    log |disc F0| << ell(log X+log ell).

Gamma and its inverse are integral units at every finite place not above P, by their monic equation with local integral trace. In L/F0 the extension is unramified outside P and ell because X^ell−gamma has unit discriminant elsewhere. At P, the relative extension is tamely totally ramified of degree ell by the valuation ±h, so discriminant exponents ell−1 at each prime above P yield total norm log cost <=(ell−1)[F0:Q] log P. At ell, gamma is a local unit, the local monic polynomial's discriminant bounds relative exponent by ell v_q(ell), total log norm cost <=ell[F0:Q] log ell. Hence

    [L:Q]<=2ell(ell−1),
    log |disc L| << ell²(log X+log ell).

Every subfield's absolute discriminant has log no larger by the relative discriminant identity. In particular all fields used below have degrees ≤Ddeg=2ell² and discriminants ≤Ddisc=exp(C ell² log X), for a sufficiently large constant C depending c,h,A,B.

The total log weight of discarded primes in §2 is O(ell² log X) uniformly, hence their total contribution to |Σχ(q)| is at most O(ell³ log X)=o(X/log X), since ell grows only as a power of loglog X.

## 4. The averaged Artin theorem and explicit moving-degree range

Use Robert J. Lemke Oliver and Alexander Smith, Faithful Artin induction and the Chebotarev density theorem, primary https://arxiv.org/pdf/2405.08383, Definition 1.8, Theorem 1.9, Proposition 1.10 and its explicit proof §6.2. A Galois field M/Q of degree d≥2 is ε-bad if some faithful irreducible character χ_M has at some H≥(log |disc M|)^(2+d/(2ε)) the absolute prime sum at least

    H/log H * exp(−c(ε,d) sqrt(log H)),
    c(ε,d)=min(sqrt(ε)/18,1/(29 sqrt d)).

For all degree d Galois fields with absolute discriminants≤Ddisc, Theorem 1.9 bounds the ε-bad set. For uniformity in moving d, use the proof's explicit conditions (6.5)–(6.7), with base degree 1:

    ε log Ddisc >= 200 d² loglog Ddisc,
    loglog Ddisc >= 10^6 d log d,
    loglog Ddisc >= 6 log C0

for an absolute C0 from Theorem 6.6. Under these, the proof in §6.2 gives the bound

    #bad <= Ddisc^[ε(1+δ_d)] (log Ddisc)^(150 d²),
    δ_d = 100(d log d)/loglog Ddisc
          + 100 sqrt(d)/sqrt(loglog Ddisc),

up to harmless absolute constants and the O(loglog Ddisc) exceptional-zero fields explicitly handled there. These explicit hypotheses avoid assuming an unspecified moving-degree implied constant from the theorem statement.

Put L1=log X,L2=loglog X, and ε_X=M ell² L2/L1 for sufficiently large fixed M. Then ε_X∈(0,1) eventually. For any d≤2ell² and ell≤L2^a,a<1/2, all displayed explicit hypotheses hold uniformly: log Ddisc=C ell² L1, loglog Ddisc=L2+O(log L2), ε_X log Ddisc=MC ell⁴ L2, and d log d=O(L2^(2a) log L2)=o(L2). Also δ_d=o(1). Summation over d≤2ell² gives

    # ε_X-bad Galois fields with these bounds
       <= exp(O(ell⁴ L2)) = X^o(1).

When ell is fixed this is a polylogarithmic count. Fields of degree one are not bad by definition and are ignored.

For every field under the discriminant/degree caps, at H=X the required lower H threshold holds: (2+d/(2ε_X)) loglog Ddisc <= (1/M+o(1))L1 < L1. Further, uniformly for all d≤2ell²,

    c(ε_X,d) sqrt(log X)
      >= min(sqrt(M) ell sqrt(L2)/18, sqrt(L1)/(29 sqrt(2)ell)),

which tends to infinity and dominates log ell (indeed the first term grows as ell sqrt L2). Thus if such a field is not bad, every faithful irreducible character prime sum at X is o(π_Q(X)/ell), uniformly over the indicated growing degree. Proposition 1.10 gives the same uniform absolute error for the Chebotarev count of any conjugacy class if the field contains no bad subfield.

We also need to know that no nontrivial subfield B0 of the fixed-for-ell cyclotomic field Q(ζ_ell) is ε_X-bad for large X, even when ell varies in the permitted range. All characters of B0/Q are Dirichlet characters modulo ell (nontrivial for faithful ones). Every such field has absolute discriminant ≥3. At the bad definition threshold log H >=(2+d/(2ε_X)) loglog |disc B0| >> 1/ε_X, hence ell≤(log H)^2 for all large X uniformly here. Classical Siegel–Walfisz for moduli up to fixed powers of log H gives every nontrivial such character prime sum O(H exp(−c_SW sqrt(log H))), with uniform positive constant c_SW. Since c(ε_X,d) <=sqrt(ε_X)/18→0, this is strictly below the bad threshold for all H in the permitted range (the log H factor is absorbed). Thus no cyclotomic subfield is bad. This argument uses SW uniformly even when ell moves, not an unjustified fixed-field assertion.

## 5. Consequence: one of two small inventories

Assume L0 is not ε_X-bad and F0 contains no ε_X-bad subfield. Since every constituent of χ is faithful and total degree ell−1, the sum of their absolute prime-sum bounds from §4 gives

    |Σ_(q<=X) χ(q)| = o(π_Q(X)).

But Proposition 1.10 gives

    # {q<=X split completely in F0}
      = (1/[F0:Q]+o(1/ell)) π_Q(X).

By the actual local roots of §2 and the negligible discarded-prime error of §3, the left prime sum itself is nonnegative up to o(π_Q(X)), with lower bound

    (ell−1) π_Q(X)/[F0:Q] − o(π_Q(X))
        >= (1/2−o(1)) π_Q(X).

Contradiction. Consequently either L0 belongs to the small bad-field inventory, or F0 contains a bad subfield B0 not lying in Q(ζ_ell) (the cyclotomic-only cases are excluded in §4).

In the first case each bad L0 contributes at most O(ell²) possible P>X, since the actual P ramifies in L0 by Newton irreducibility and log |disc L0|<=C ell² log X. This directly extracts the actual exterior prime from the inventory.

In the second case, since [F0:Q(ζ_ell)]≤2, any such B0 satisfies F0=B0 Q(ζ_ell). Hence each bad B0 specifies one F0, and all its quadratic subfields (including Q separately) give at most O(ell²) possible fields Q(gamma). So their signed squarefree discriminant-kernel parameters D form a set of X^o(1) size, independently of P,s. For fixed ell all these counts are polylogarithmic. Here D is the signed squarefree kernel of (sP^h+c)^2−P^(2h), not necessarily the signed fundamental discriminant.

## 6. Extract P from one quadratic field and one midpoint

For a fixed D and fixed s, the equation is

    (sP^h+c)^2−P^(2h) = D u²

with integral u (since D is squarefree and the left side integral; its rational square root after division by D must be integral). All involved quantities have polynomial height uniformly, and D≠0 because t is not a half-integer.

If s≠±1, complete the square:

    ((s²−1)P^h+sc)^2 − D(s²−1)u² = c².

This is a nonzero norm equation with fixed right side, in a possibly varying quadratic field, or split if D(s²−1) is a square. If s=±1 and h even, instead use

    (2 s c P^(h/2))² − 2 s c D u² = −2 s c³.

Again a fixed nonzero right side. For either equation x²−K0 u²=C0 with K0≠0, if K0 is a nonnegative square, ordinary integer factorization gives O_c(1) solutions. Otherwise x+u sqrt(K0) is an algebraic integer in the quadratic field of nonzero fixed integral norm C0, so its integral ideal divides (C0). At most O_c(1) integral ideal divisors are possible uniformly in the field (at most two primes above every fixed prime dividing C0, with bounded exponents). Candidate generators for each ideal differ by a unit, and both archimedean embeddings of each candidate are at most X^O(1), at least X^(-O(1)) by the nonzero norm. In an imaginary quadratic field there are at most six units, and in a real quadratic field any positive fundamental unit >1 is at least the golden ratio, so at most O(log X) generators occur. This proves O(log X) possible x,u uniformly even for polynomially moving K0. In each case x determines P injectively (s²−1≠0 or 2sc≠0). Thus the quadratic-field inventory yields X^(β+o(1)) possible pairs P,s after summing the prescribed midpoint menu. For fixed ell this is X^β times a polylogarithm.

The restriction h even in the theorem is needed here for s=±1. If the prescribed s menu avoids ±1, the proof gives the same result for arbitrary fixed h with ell∤h. The first bad-trace-field case did not use h even.

## 7. Transfer to physical rows

For each candidate P,s,ell the actual equation is

    P^h(C_ell(k)−2s)−2c=2n!.

This is the same separable polynomial fibre as in the independently checked earlier rational trace sieve (the level 2t is not ±2), with coefficient logheight O(ell+log X) and degree ell polylogarithmic. Its elementary weighted closest-root Gram bound gives O((ell+log X)log X) physical rows uniformly. Briefly the total local discriminant valuation budget is polylog X, the 2-adic coordinate has weight ≍X, retain a largest common 2-label class (loss factor ≤ell), then Cauchy on root labels at every other prime and arch trace size log|k|≤log((N+J)!)/ell+O(1) on blocks J≈min(X,ell X/log X) give O(log X) retained roots per block. Restoring labels and blocks proves the bound.

Multiplying by the X^(β+o(1)) candidate pairs, and summing the at most (loglog X)^a possible ell, gives X^(β+o(1)) physical exceptions. Fixed finite ell menus give the stronger stated X^β polylogarithmic count. No assumption on a row-dependent choice of actual owner P was made.

This does not exclude arbitrary isolated squareowners: their actual cofactor Pell index can already be 1, and if not, its odd prime factor can still lie between this growing cutoff and the unconditional two-log upper bound. The use of the named averaged Artin theorem is unconditional but substantial; no priority claim.
