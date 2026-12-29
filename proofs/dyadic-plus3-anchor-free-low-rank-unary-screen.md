# Anchor-free actual +3 rows excluding all ordinary low-tame-rank square owners

AI-assisted proof note, 29 December 2026. This gives actual rows of one fixed shift with no deliberately repeated anchor. It complements the previous [exact cubic-profile frequency theorem](dyadic-plus3-even-row-cubic-reciprocity-graph.md), which used a repeated anchor, and the general low-rank full-removal theorem (stronger removal but different rank/density tradeoff). Neither arbitrary high-rank nor arbitrary common-Wieferich square owners are excluded.

## Result

Write N_m=4^m+3 (original exponent n=2m), d_q=ord_q(4) for primes q>3, and call q ordinary when v_q(2^{q−1}−1)=1 (equivalently v_q(4^{d_q}−1)=1). There exist absolute constants c,C,R₀>0 such that, for all large X and R₀≤R≤c log X, at least

    X exp(−C√R)

actual integers m∈[X,2X], m≡0 mod6, satisfy these three properties:
- No prime q≤2R with d_q≤R divides N_m. In particular every prime factor of N_m exceeds R+1 (since d_q≤q−1, and 2,3 never divide N_m).
- No ordinary prime q with d_q≤R divides N_m to depth≥2, at ANY prime height.
- Some actual prime q has d_q>R, 2 noncubic modulo q, and v_q(N_m) not divisible by3.

For R comparable to a sufficiently small constant times log X, this is a set of X exp(−O(√log X)) actual rows. No low-rank common-Wieferich square owner q>2R is claimed excluded, and no generic high-rank square owner is controlled.

## 1. Independent tame-digit contact avoidance

Take L=lcm(1,…,floor(2R),6), and B=√(2R). Restrict every prime-power coordinate p^{v_p(L)} with p≤B to zero, that is, impose m divisible by their product M_small. For large R, m≡0 mod6, and log M_small≤π(B)log(2R)=O(√R) by Chebyshev's upper prime count bound. The remaining coordinates are x_r=m mod r for primes B<r≤2R, since r²>2R. CRT identifies these unrestricted coordinates with all residues satisfying the small-coordinate condition modulo L.

For any possible prime contact q with d_q≤R, the tame contact fixes at most one class modulo d_q. The additional oriented root of −3 in Q(√−3) is determined by 2^m modq, hence by m mod ord_q(2), which divides 2d_q. Every d_q≤R has at most one prime factor r>B, to exponent one. If no such prime factor exists, d_q|M_small and q does not contact: 4^m+3≡4 modq. If there is a large parent r, all other prime-power factors of d_q divide M_small. Thus q's contact depends solely on x_r, and can occur at only one NONZERO residue (possibly none) of x_r. The parent factor in ord_q(2) is the same, and its remaining factors divide M_small; therefore orientation is determined by that x_r as well.

For every prime q≤2R with d_q≤R and a large parent r, forbid its contacting residue of x_r (regardless of any ordinary or Wieferich status). Since r|d_q|(q−1) and r,q are odd, q=1+2kr for an integer k≥1. There are at most R/r such possible q≤2R for each r. Hence each large coordinate x_r is forbidden at most R/r values, all nonzero, and its allowed set D_r contains 0. Since r²>2R, |D_r|≥r−R/r>r/2. If r is not a possible parent, take D_r to be its whole residue set.

These restrictions are independent per coordinate. Their relative density among assignments with all small coordinates zero is at least
    ∏_{B<r≤R, prime} (1−R/r²)
    ≥ exp(−2R∑_{n>B}1/n²) = exp(−O(√R)).
Here R/r²<1/2 justifies the elementary logarithmic bound. Together with the small-coordinate modulus cost this gives an allowed set of residues modulo L with density exp(−O(√R)). Every such class avoids ALL contacts at q≤2R having d_q≤R, no depth assumption whatsoever.

## 2. Unary cubic profile and nonzero support without an anchor

Let S_R be the finite bank of colored primes q>2R having d_q≤R and 2 noncubic modq (each divides some 4^d−1, d≤R). For a prime with a tame contact, put s_q=v_q(4^{d_q}−1)≥1 and t_q=v_q((-3)^{q−1}−1). Elementary cyclic-unit lifting gives exactly two possibilities:
- if t_q<s_q, every contact has fixed depth t_q;
- if t_q≥s_q, there is a unique compatible contact class modulo d_q q^k at depth≥s_q+k, for every k≥0. In particular a tame contact has exact minimum depth s_q except on a single class modulo d_q q.

This follows because the order of 4 modulo q^{s_q+k} is d_q q^k, and the lifted group contains −3 whenever its tame class is compatible and its principal-unit depth is ≥s_q. In the bounded case compare their (q−1)-power principal digits: the depth of 4^m is ≥s_q and that of −3 is t_q, so their difference has depth t_q by the unit derivative of the (q−1)-power map at a common tame residue.

Define e_q^min(x) to be zero for no contact, otherwise that fixed bounded depth or the minimum unbounded depth s_q. It is determined by the tame class. The oriented cubic character χ_q(2) (logarithm in F₃ relative to the reduction of ω=(-1+√−3)/2 at 2^m+√−3=0) is likewise determined by the tame orientation; on a noncontact its product with e_q^min is defined as zero. Therefore on our small-coordinate-zero domain the finite F₃-valued function
    F(x)=−2−∑_{q∈S_R} e_q^min(x) χ_q(2)
is a constant plus a sum of purely unary functions of the large coordinates x_r: each contacting prime has exactly one parent r and its minimum-depth contribution depends solely on x_r. The first term −2 is the [exact total cubic profile](dyadic-plus3-even-row-cubic-reciprocity-graph.md), ∑_{all q|N_m} v_q(N_m)χ_q(2)=−2 for every positive even m. At x=0 all d_q divide m, so F(0)=−2≠0. In particular no actual repeated prime is used to force nonzero profile.

On the independent allowed product ∏D_r, either all unary functions are constant, in which case F is its nonzero value at zero everywhere, or at least one unary term (grouped by coordinate) is nonconstant. Fix every other coordinate: the remaining coordinate then takes at least two different F₃ values as it varies within D_r, so at least one value gives F≠0. As |D_r|≤r≤2R, the proportion of nonzero-F assignments in the product is at least 1/(2R), in both cases. Hence there are at least L exp(−O(√R)) distinct classes modulo L satisfying all contact avoidance restrictions of Section 1 and F≠0 (the extra factor 1/(2R) is absorbed). This argument uses no distribution hypothesis on prime q contacts.

## 3. Exact lifts by a dimension-one sieve

Fix one of these classes m=a+Lt in [X,2X]. For every contacting colored q in S_R with unbounded depth, the sole exceptional exponent class modulo d_q q at depth≥s_q+1 corresponds to exactly one forbidden residue of t mod q: d_q|L and q>2R so gcd(L,q)=1. Avoid it to make the corresponding minimum-depth profile exact. All bounded contacts already have their fixed depth for every lift.

Additionally, for every ordinary q>2R with d_q≤R, if it contacts on the tame class, its square-contact class modulo d_q q corresponds to exactly one forbidden t residue mod q (ordinary s_q=1). If a q is counted by both rules its two forbidden residues coincide. Thus at most one forbidden residue per prime suffices to make the entire colored bank profile exact and remove square contacts at every ordinary low-order q>2R. The ordinary q≤2R with d_q≤R are already absent by Section 1, irrespective of lifts.

All primes in this sieve divide some 4^d−1 with d≤R; hence they are less than 4^R. Write H for the number of integers t in the interval, H=X/L+O(1), with log L=O(R). For any squarefree product d of the sieving primes CRT gives the count of simultaneous forbidden-residue hits as H/d+O(1). To use the conventional divisibility formulation, translate the t interval by one residue via CRT so that every forbidden residue becomes zero; interval length and discrepancies are unchanged.

Apply the dimension-one lower bound of [H. Iwaniec, Rosser's sieve, Acta Arithmetica 36 (1980), Theorem 1](https://www.impan.pl/shop/publication/transaction/download/product/102606?download.pdf=). Its dimension hypothesis is uniform for any subset of primes with local weights 1/p, by the Mertens product estimate. The product V(z) of surviving local fractions satisfies V(z)≥c'/log z for z=4^R. Taking level y=H^(1/2) gives total absolute remainder up to y of O(y). For s=log y/log z exceeding a sufficiently large fixed constant, the lower sieve function is bounded positively away from zero (it tends to 1 as s→∞) and the error term in Theorem 1 tends to zero uniformly for such s. We obtain at least
    c'' H/log z − O(H^(1/2))
surviving integers t in the class. Choose c in R≤c log X sufficiently small: then H≥X^(1/2), s exceeds the required fixed constant uniformly and the square-root error is negligible, so the count is ≫ H/R. This uses only one-residue CRT errors, not equidistribution of the original prime contacts.

Summing this uniform bound over all nonzero-profile allowed classes of Section 2 gives ≥X exp(−C√R) actual rows, absorbing the factor 1/R. On each retained row the minimum-depth colored profile from S_R is exact, differs from the total cubic profile, and there are no low-rank colored factors ≤2R. Consequently some actual colored prime outside S_R has depth not divisible by3, and its tame order exceeds R. The other two result clauses hold by the explicit contact and square-lift avoidance.

These are genuinely anchor-free actual rows and low-tame-rank ordinary-owner exclusions. All unrestricted higher-order contacts and nonordinary repeated contacts of low rank but high prime height remain open.
