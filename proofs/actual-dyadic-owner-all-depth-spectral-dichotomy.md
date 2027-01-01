# Actual dyadic-owner spectral pressure and pointwise fresh-source dichotomy at every depth, including plateau owners

1 January 2027. Fix an odd nonzero integer c, N_m=2^m+c, n≥2, and any actual odd prime p|N_n. Write h=v_p(N_n)≥1, d=ord_p(2)>1, w=v_p(2^d−1)≥1 and L=min(n−1,p−1). The companion [all-offset spectral bounds](lifted-dyadic-owner-neighbor-reciprocal-spectral-pressure.md) treated h>w. Here both h=w and h<w, including native square owners, are covered without a restriction on p or the relative sizes of d and n. All statements use actual neighboring rows, not hypothetical squarefree or compressed rows. For negative c the finitely many negative N_m cause no change: valuations are of absolute values and the logarithm ignores signs.

Theorem 1 (spectral). Suppose L≥6 (any h≥1). For all prime q≠p occurring in the actual 2L neighboring rows, with principal logarithm ℓ_p(q) nonzero modulo p^{w+1}, put e_q=max_{1≤r≤L}v_q(N_{n±r}), D_q=ord_{q^{e_q}}2. Let P(X)=lcm_q(X^{D_q}−1) in Z[X] and D=deg P. If Q is this active source set, then it is nonempty and
    D ≥ max( floor((L−1)/d)+1, (min(L,d−1)−1)/2 ).
In addition D≥(L−1)/3, uniformly in d and all depths. The companion h>w case gives stronger bounds in its deep sectors. Hence some actual source has lifted period D_q≳√L. More precisely, if T=max_q D_q, then (3/π²+o(1))T²≥D, so T≥(π/3−o(1))√L. This is a necessary lower-source constraint, not square-owner exclusion.

Theorem 1a (all-depth sparse high-layer necessity). For every h≥1, split the actual active valuation layers at any period cutoff T<p. Let P_T be the least common multiple of X^a−1 for all low periods a=ord_{q^j}2≤T occurring in the actual finite window (use X−1 if there are none), D_T=deg P_T. If D_T≤L/16 and L≥32, the union of actual high-layer events across the two neighbors contains at least L/[16(D_T+1)] distinct offsets. In particular, with e'_q the smallest included actual high period for each high-source q,
    Σ_{q with high layers}(1+L/e'_q) ≥ L/[32(D_T+1)].
This is an actual high-layer support constraint for all owner depths, even when the high-layer digit contributions cancel.

Theorem 2 (pointwise fresh-or-recurrence). Suppose |c|>1, H→∞, 2H<n, p>2H, with no relation between h and w. Then the exact [two-center dichotomy](lifted-dyadic-owner-pointwise-two-center-dichotomy.md) holds (the signs may be exchanged, since all valuation formulas and ℓ_p(−1)=0 are unchanged): either ≫H/log H distinct old primes q>H, each dividing N_n or M_n=2^n−c, with distinct prime offset r∈(H,2H] and actual neighboring depth exceeding its own base lift w_q, or ≫_c (log H)^3/[(loglog H)(logloglog H)^3] distinct actual fresh source primes q∤N_n M_n with rank >c_0(c)(log H)^2/(logloglog H)^2 and ℓ_p(q) nonzero mod p^{w+1}. This includes every actual square owner of any plateau depth, and even ordinary simple contacts. For h≤w, the anchor digit still has sufficient entropy even though the ratio is no longer congruent to −2^r at precision p^{w+1}. No rarity of selected central owners follows.

## 1. An exact progression formula at all depths

For d∤r, both genuine neighbors are p-units; restrict to 1≤r≤L. Let η=N_n/c, t=2^r and ℓ_p the principal logarithm on p-units, with ℓ_p(2)=p^w u, u a p-unit. The exact ratio is
    N_{n+r}/N_{n-r} = −t (1−η t/(t−1))/(1+η/(t−1)).
Thus F(r)=Σ_{q≠p}(v_q(N_{n+r})−v_q(N_{n-r}))ℓ_p(q) obeys
    F(r) = r ℓ_p(2)+G(t),
    G(t)=log(1−η t/(t−1))−log(1+η/(t−1)).
For any r,s with d∤r and r≡s mod d, we have v_p(t_r−t_s)≥w. The inputs of each pair of logarithms in G differ by a quantity of valuation at least h+w, because t_r−1 and t_s−1 are p-units. All inputs are 1 mod p^h. Consequently G(t_r)≡G(t_s) mod p^{w+1} for every h≥1. Along each nonzero residue class b mod d,
    F(b+kd) ≡ (b+kd)ℓ_p(2)+g_b mod p^{w+1}. (1)
Furthermore:
- h>w: G(t)≡0 mod p^{w+1}, recovering the old linear digit.
- h=w: F(r)/p^w mod p = u_0 r−η_0 (t+1)/(t−1), with u_0=u mod p and η_0=η/p^h mod p both nonzero.
- h<w: F(r)/p^h mod p = −η_0 (t+1)/(t−1), a nonconstant fractional linear function injective in t∈F_p\{1} since p is odd.
The last case gives injectivity modulo p^{w+1} across different tame residues already at depth h, and within each tame residue by (1), since distinct r in [1,L] have difference not divisible by p. This proves injectivity on all nonmultiple offsets even for h<w.

## 2. Spectral degree from the initial nonmultiple interval and the nonzero progression

For actual q≠p occurring in the finite neighbor window, q∤2c; for each j≤e_q, the exact hit class 2^m≡−c mod q^j is either empty or a single class modulo ord_{q^j}2. Hence the truncated valuation difference in r extends to a D_q-periodic integer sequence, matching the actual values throughout the finite window. In particular the actual source sum F modulo p^{w+1} satisfies P(S)F=0 on every fitting consecutive subwindow. At offsets with d|r we need not identify a logarithmic ratio: the source-sum definition still agrees with the truncated valuation sequence. We never use a ratio identity there.

The active set is nonempty when L≥6. For h>w the digit at r=1 is nonzero. For h≤w, otherwise F(r)≡0 mod p^{w+1} at every nonmultiple offset. If d≤3, the progression r=1+kd contains at least two terms, contradicting (1). If d≥4, the first three offsets 1,2,3 are allowed. For h<w the nonconstant fractional linear digit cannot vanish at all three distinct t values. For h=w, a zero at r with t=−1 is impossible since u_0r≠0. Otherwise simultaneous zeros would require r(t−1)/(t+1) to be constant. At r=1,2 these ratios are 1/3 and 6/5, equal only modulo p=13; at r=3 the ratio is 7/3, which differs from 1/3 modulo 13. This excludes simultaneous vanishing.

Assume D<L<p, else the bound is immediate. Since D_q≤D<p for each q, the polynomials X^{D_q}−1 are separable modulo p, so their union of root sets has exactly D roots and P mod p is squarefree. If Q nonempty, P(1)=0 and P'(1)≠0.

Let B=min(L,d−1), and first suppose D<B. For r=1,...,B−D the shifted arguments all satisfy d∤(r+j). Write P(X)=Σ a_j X^j and α_j=2^j mod p. All α_j are distinct for j≤D<d. 
For h>w, applying P(S) to the normalized linear digit modulo p^{w+1} immediately contradicts annihilation when D<B, since u_0 P'(1)≠0. Thus D≥B in this case.
If h=w, apply P(S) to the normalized first nonzero digit. As a rational function in X=2^r the output is
    u_0 P'(1)−η_0 Σ_j a_j (α_j X+1)/(α_j X−1).
Its constant limit at infinity is u_0 P'(1)≠0 (sum a_j=P(1)=0), and each nonzero summand has a distinct simple pole. Thus it is nonzero and has at most D+1 zeros away from the poles after clearing denominators. If h<w, the corresponding normalized output is just the second sum, still nonzero by distinct simple poles for nonzero a_j. It has at most D+1 zeros as well. The B−D arguments are pairwise distinct modulo p (their exponents are <d). None is a pole. The annihilator forces all these to be zeros, proving B−D≤D+1, or D≥(B−1)/2.

For the other bound, take r=1+kd for k=0,...,K−1, with K=floor((L−1)/d)+1. These r all avoid the missing class. A D_q-periodic sequence sampled on this progression has period E_q=D_q/gcd(D_q,d). The new annihilator P_*(X)=lcm_q(X^{E_q}−1) has degree D_*≤D: its roots are exactly the dth-power image of the root set of P, since each relevant order is prime to p. If D_*<K, then applying P_*(S) to (1) on this k-window yields dℓ_p(2)P_*'(1) nonzero modulo p^{w+1}, contradicting annihilation. Hence D≥D_*≥K. Combining proves the first displayed bounds.

## 2a. Linear full-window bound by a rotation of the sparse difference

This strengthens the progression argument to a bound linear in L even when d is of order √L. If d≥L the initial rational bound already gives D≥(L−2)/2≥(L−1)/3 for L≥6. Thus take d<L and M=L−d. Work modulo p^{w+1} in a finite unramified extension ring containing all prime-to-p roots of unity of orders D_q and d. Such an extension exists because the orders are prime to p; their distinct Teichmüller roots have unit differences. The periodic valuation extensions in §2 define a global source-sum sequence F over this ring, annihilated by P. In particular it is a linear combination of simple exponential sequences λ^r with λ a root of P (solve a unit Vandermonde system on D consecutive values, then use the monic recurrence with unit constant coefficient). Its restriction to the actual window is the genuine source sum.

Define the global sequence
    A(r)=F(r+d)−F(r)−C,   C=dℓ_p(2).
As P(1)=0, A has the same simple spectral support within the roots of P. Its coefficient at λ=1 is −C≠0 modulo p^{w+1}, and at every other λ with λ^d=1 it is zero, even if that root belongs to P. On the observed interval 1≤r≤M, all nonmultiple r of d have A(r)=0 by (1).

First, A vanishes on its initial min(d−1,M) consecutive positions but is not globally zero (its λ=1 coefficient is nonzero). Since D simple spectra with unit mutual differences are determined by D consecutive values, we get
    D > min(d−1,M), i.e. D≥min(d,M+1).
Second, choose a primitive dth root ζ in the ring; d>1. The globally defined sequence
    B(r)=(ζ^r−1) A(r)
has simple spectral support contained in roots(P) ∪ ζ roots(P), of cardinality≤2D and pairwise unit differences. It vanishes on every r=1,...,M: at multiples of d the multiplier is zero, elsewhere A is zero by the observed progression relation. Yet B is not identically zero: its spectral coefficient at root ζ is the λ=1 coefficient of A minus the λ=ζ coefficient of A, equal to −C≠0. Thus M<2D. This elementary rotation argument requires no extrapolation of the actual formula outside its observed window; only the periodic source extension is extrapolated.

If d≤M+1, then D≥d and 2D>M imply 3D>L. Otherwise D≥M+1 and the initial interval bound gives 2D≥d−2, hence 3D≥L−1. In all cases D≥(L−1)/3. Finally the union-of-divisors degree D≤Σ_{j≤T}φ(j)=(3/π²+o(1))T² gives the stated sqrt(L) lower period. This argument is valid also for h>w, since (1) and the initial linear constraint hold there too. The companion stronger deep-owner bounds are compatible with this one.

## 2b. Sparse high-layer support, at every depth

Each q's valuation in the window is the sum of its genuine layer indicators up to its observed e_q. Decompose the source sum F=F_low+F_high by the indicated bound on the layer period. The low sum has a global extension annihilated by P_T; it agrees with the actual low layers, regardless of whether that q also has high layers. Let K count the union of offsets r where some high layer of either actual neighbor is nonzero. Thus F_high(r)=0 outside these K offsets. The support may be larger than the support of the high sum because cancellation is possible.

Assume first d≤L/2, so M=L−d≥L/2. Repeat the rotation argument of §2a but with A_low(r)=F_low(r+d)−F_low(r)−C, C=dℓ_p(2), and B_low(r)=(ζ^r−1)A_low(r). Since P_T(1)=0 and D_T<p, B_low still has at most 2D_T simple prime-to-p spectra, and its coefficient at ζ is −C≠0. For any r=1,...,M where neither r nor r+d is a high-layer event, the exact full-sum progression identity (1) implies B_low(r)=0; this is automatic on multiples of d as well. Every consecutive block of 2D_T observed offsets must have some nonzero B_low, by the unit Vandermonde argument. Hence there are at least floor(M/(2D_T)) such nonzero positions, each requiring a high-layer event at r or r+d. Each event accounts for at most two such positions. As D_T≤L/16 and M≥L/2, the number K is at least .5 floor(M/(2D_T))≥L/(16D_T).

If d>L/2, take B=min(L,d−1)≥L/2−1 and use the initial nonmultiple interval. On r=1,...,B−D_T, P_T(S)F_low(r)=0. If h>w, the normalized P_T(S)F(r) mod p^{w+1} is everywhere nonzero because the full digit is linear there and P_T'(1) is a unit. If h=w or h<w, the rational proof of §2 gives at most D_T+1 zeros on this initial interval, with the polynomial P_T in place of P; the hypotheses D_T<d and P_T(1)=0 hold. Consequently there are at least B−2D_T−1≥3L/8−2≥L/4 nonzero starts. Each needs a high event among the D_T+1 shifted offsets, so K≥L/[4(D_T+1)]. These two cases prove the claimed (weaker uniform) constant.

For each actual high-source q, its high valuation levels are nested. The high-event set per sign is therefore contained in the hit progression of period e'_q of its first high layer. Its size is at most 1+L/e'_q, and the two signs combined contribute at most twice this. Summing gives K≤2Σ_q(1+L/e'_q), which proves the reciprocal-layer necessity. This argument applies to all h≥1 and signed odd shifts, because (1) applies all depths away from multiples of d, and the linear/rational expressions hold on the first nonmultiple interval.

## 3. General anchor entropy on prime-offset subsets

Fix H→∞ with 2H<n and p>2H. As in the companion pointwise recurrence dichotomy, use prime offsets H<r≤2H, deleting the at most one with d|r. The old-factor argument is independent of h,w. It either yields the first alternative, or supplies a subset R of ≫H/log H prime offsets on which all old-factor valuation differences except possibly q=3 vanish. Only the entropy of the observed anchor digit in the second case changes.

For h>w and h<w we already have injectivity modulo p^{w+1}; entropy is log|R|. For h=w use f(r)=u_0 r−η_0(2^r+1)/(2^r−1) mod p. On each fixed nonzero tame residue class this is injective by u_0≠0 and 2H<p; hence any fiber has size ≤d. It follows that entropy Ent(f)≥log|R|−log d.

A complementary collision bound works for every 1≤a≤H. For r,r+a in the window, both allowed, if d|a no collision is possible, since the rational term is unchanged and u_0 a≠0. Otherwise write x=2^r mod p, z=2^a mod p. The equality f(r+a)=f(r) gives
    u_0 a(zX−1)(X−1) = η_0 [ (zX+1)(X−1)−(X+1)(zX−1) ] at X=x.
The left leading coefficient u_0 a z is nonzero; the right is linear in X. This is a nonzero quadratic with at most two roots. Each permissible root x occurs at most H/d+1 times as r varies in the interval. Thus the number of ordered equal-digit pairs on R (including diagonal) is O(H(H/d+1)). The collision entropy bound yields
    Ent(f) ≥ log(|R|² / O(H(H/d+1)))
            ≥ log min(H,d) − O(loglog H).
Taking the maximum of this bound and the fiber bound proves Ent(f)≥(1/2)log H−O(loglog H), uniformly even if d is small or much larger than H. Indeed for d≤H, max(log d,log(H/d))≥(1/2)log H, and for d>H the collision bound alone suffices.

The active actual valuation-difference vector on R determines this digit, so by entropy subadditivity it supplies ≥(.5−o(1))log H. All source entropy and rank-two inventory bounds of the companion proof apply unaltered: individual source entropy ≪ψ(d_q)+b_H log H, possible q=3 entropy O(1), supporting rank log inventory ≪_c Y^{3/2}. Choose the low rank cutoff c_0 log²H/(logloglog H)² with sufficiently small c_0 to spend at most (.25+o(1))log H, instead of (.5+o(1)). The remaining high-rank fresh source cost per source is still O_c((loglog H)(logloglog H)^3/log²H). It forces exactly the stated order of magnitude of genuine fresh primes, at any owner depth.

Theorem 2 follows. The proof only claims a local recurrence or actual source bank, not that any individual original repeated owner is impossible.