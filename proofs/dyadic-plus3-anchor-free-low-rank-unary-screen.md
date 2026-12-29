# Anchor-free actual +3 rows excluding all ordinary low-tame-rank square owners

AI-assisted proof note, 29 December 2026. This gives actual rows of one fixed shift with no deliberately repeated anchor. It complements the previous [exact cubic-profile frequency theorem](dyadic-plus3-even-row-cubic-reciprocity-graph.md), which used a repeated anchor, and the [general low-rank full-removal theorem](shifted-power-superlog-joint-low-order-profile-recurrence.md) (stronger removal but different rank/density tradeoff). Neither arbitrary high-rank nor arbitrary common-Wieferich square owners are excluded.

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

## 4. Weighted short-interval variant beyond the logarithmic rank scale

The same conclusion, with the same density lower bound X exp(−C√R), holds throughout
    R₀ ≤ R ≤ c (log X)^(4/3) (loglog X)^(2/3)
for a sufficiently small absolute c. In particular, at the new endpoint the bound is X exp(−O((log X)^(2/3)(loglog X)^(1/3)))=X^(1−o(1)). This improves the allowable low-order threshold in the anchor-free ordinary-owner and colored-witness theorem, not the types of high-order contacts controlled. It uses the joint contact bank of the [superlogarithmic full-removal theorem](shifted-power-superlog-joint-low-order-profile-recurrence.md) but a different weighted sieve to retain the larger row count. We do not enumerate a whole period L in this variant.

### 4.1 Joint bank bound and sparse unary activity

Let Q_R be the primes q>3 with d_q≤R admitting any actual tame −3 contact. For every q in this bank, the group generated by 4 and −3 modulo q has order d_q≤R. Pigeonhole the pairs (u,v)∈{0,…,ceil(√R)}² by their group images. Some nonzero difference pair, with |u|,|v|≤ceil(√R), satisfies 4^u(-3)^v=1 modq. This rational product is not 1 in Q, by multiplicative independence of 4 and 3; its difference from 1 has nonzero integral numerator with log absolute size O(√R). The denominator has primes only 2,3. Thus every q divides the product of these nonzero numerators over all such nonzero pairs, whose log absolute size is O(R^{3/2}). In particular
    ∑_{q∈Q_R} log q ≪ R^{3/2}.                          (5)

Retain the small-coordinate-zero progression m=M_small t from Sections 1–2, with B=√(2R), log M_small=O(√R). For each prime r in (B,2R], let b_r(x_r) be the allowed indicator (1 unless x_r is forbidden by some q≤2R contact), and write h_r(x_r) for the sum over colored q>2R assigned to this parent of their minimum-depth cubic profile values. Thus F(x)=−2−∑ h_r(x_r). The h_r always vanish at 0. Define U_r as the union of residues at which some compatible low-order q assigned to r can contact, whether q≤2R or q>2R. Then b_r and h_r equal 1 and 0, respectively, off U_r. Put κ_r=|U_r|, and count only compatible contacts on this small-coordinate-zero progression when computing U_r. Every q is assigned to at most one parent r.

There is an extra bound for a given parent r. For a compatible q with d_q=r k, k|M_small, we have k|m on every allowed m, so 4^{r m}=1 modq. The actual tame relation then gives (-3)^r=1 modq. Hence all these q divide the fixed nonzero integer (-3)^r−1 and exceed r. Consequently κ_r≪r/log r, uniformly. From (5), since every q with a parent exceeds B, ∑κ_r≪R^{3/2}/log R. Taking Y=R^{3/4}√log R (which lies between B and R for large R), Chebyshev's prime count bound gives
    S := ∑_{r>B} κ_r/r
        ≪ π(Y)/log R + R^{3/2}/(Y log R)
        ≪ R^{3/4}/(log R)^{3/2}.                     (6)
These sparse activity bounds include both the low-prime contact bans and the high-prime minimum-depth profile terms.

Let G(x)=1_{all b_r=1}·1_{F(x)≠0}. This is a genuine 0–1 function of the large coordinates. Its uniform independent-coordinate mean μ satisfies μ≥exp(−C₁√R), by the allowed-product and nonconstant-unary arguments of Sections 1–2 (absorbing the factor 1/(2R)). As χ values are in F₃, using a complex primitive cube root of unity ω we can express G as
    G(x)=(2∏ b_r(x_r) − ω^(−2)∏ b_r(x_r)ω^(−h_r(x_r))
                      − barω^(−2)∏ b_r(x_r)barω^(−h_r(x_r)))/3.   (7)
Each of the three products is over functions a_r with |a_r|≤1 and a_r=1 off U_r. Denote g_r=a_r−1, so |g_r|≤2 and g_r=0 off U_r.

### 4.2 Truncated product estimates with arbitrary independent extra residue classes

Take K=ceil(C₂ R^{3/4}/(log R)^{3/2}) with a sufficiently large fixed C₂, so K≥12e(S+1) for all large R by (6) (increase R₀ if necessary). For any one product P(x)=∏(1+g_r), truncate its expansion to subsets I of size at most K:
    P_K(x)=∑_{|I|≤K} ∏_{r∈I} g_r(x_r).
Let T(x)=# {r : x_r∈U_r}. For T≤K this is exact. If T>K, |P|≤1 and |P_K|≤∑_{l≤K}2^l binom(T,l). Since binom(T,l)≤binom(T,K+1) binom(K+1,l) for l≤K, we have pointwise
    |P−P_K| ≤ (1+3^{K+1}) binom(T,K+1).
Under uniform independent large coordinates,
    E binom(T,K+1) =∑_{|I|=K+1}∏_{r∈I}(κ_r/r)
                    ≤ S^{K+1}/(K+1)!.
The resulting Haar approximation error is ≤ e^(−c₃K) for fixed c₃>0 by the factorial bound and the choice of K.

Now t ranges over the interval m=M_small t∈[X,2X], with H=X/M_small+O(1) successive integers, and x_r=M_small t modr. Let d be any squarefree product of primes >2R and fix any single residue t mod d (including d=1). For a product term with nonzero g_r support on I, CRT gives its sum over this residue class as H/d times its independent-coordinate mean, with absolute error ≤∏_{r∈I}(2κ_r). Indeed M_small is a unit modulo each r, d is coprime to these coordinates, and each individual residue tuple has interval discrepancy ≤1. The same argument for the binomial T moment gives error ≤∑_{|I|=K+1}∏κ_r. After multiplying by 1+3^{K+1}, all these errors together, including the truncated product's terms, are bounded by
    E_R = exp(O(K log R)) = exp(O(R^{3/4}/√log R)),
using ∑κ_r≪R^{3/2}/log R. Combining the independent and interval approximation errors and the three formulas in (7) yields uniformly in d and its chosen residue
    ∑_{t in interval, t in chosen residue mod d} G(x(t))
      = (H/d) μ + O((H/d)e^(−c₄K) + E_R).             (8)
Here the constants in the exponential bounds are absolute. Neither these estimates nor (8) require full large-coordinate periods to fit in the actual interval.

### 4.3 Low-level weighted sieve, then direct tail removal

By construction, every t with G=1 already avoids all low-rank q≤2R contacts and has mismatched minimum-depth colored profile. For each q>2R in Q_R that is either ordinary or colored with unbounded contact, forbid one residue of m mod q irrespective of its current tame parent phase: the exceptional higher-than-minimum contact class modulo d_q q determines a unique residue modulo q (q∤d_q). In the ordinary case this is the square lift. If a q belongs to both types, the same residue is forbidden. Since q>2R, M_small is a unit modulo q, and the corresponding forbidden residue of t modq is unique. If there is no relevant exceptional class, omit q. This over-sieving is stronger than strictly needed; it ensures all retained G=1 rows will have both the exact low-order colored profile and no ordinary low-order square owners.

For the sieve take z=exp(C₅√R), with C₅ an absolute constant to be chosen large, and initially forbid only these q≤z. Because the sieve set consists of primes >2R, simultaneous forbidden residues over any squarefree d are exactly the situation of (8). Treat A={t in interval:G(x(t))=1} as the actual nonnegative sieve set, with main size H μ and remainder
    |r_d|≪ (H/d)e^(−c₄K)+E_R.
The dimension-one Mertens hypothesis of Iwaniec's lower sieve, cited above, holds uniformly and V(z)≫1/log z≫1/√R. At level y=X^(1/4), sum of absolute remainders is
    ≪ H e^(−c₄K) log y + y E_R.                      (9)
CRT translation again makes the one-residue constraints ordinary divisibility, without affecting counts.

The range R≤c₀ log X for a sufficiently small fixed c₀ was already proved in Section 3. In the remaining range c₀ log X<R≤c(log X)^(4/3)(loglog X)^(2/3), the lower sieve parameter s=log y/log z grows uniformly without bound, and K/√R→∞ with K≫loglog X. Thus the first term of (9) is negligible relative to H μ/√R, since μ≥exp(−C₁√R). Also R^{3/4}/√log R ≤ C c^{3/4} log X uniformly at the upper endpoint (and is increasing for large R). Choosing c sufficiently small makes E_R≤X^(1/4) and y E_R≤X^(1/2). Since log M_small=O(√R)=o(log X) in this range, the main term H μ/√R is X exp(−O(√R))=X^(1−o(1)) and dominates this second error. The lower sieve theorem gives at least X exp(−C₆√R) actual G=1 exponents surviving the q≤z restrictions, with C₆ absolute and independent of fixed C₅ except for harmless factors 1/C₅ in V(z). In particular C₆ can be fixed sufficiently large to absorb any fixed C₅ for all large X; the remaining sieve parameter s still tends to infinity.

Finally forbid the residues for q>z. Each such q removes at most X/q+1 actual m in [X,2X], even without the earlier restrictions. By (5), their total is at most
    #Q_R ·(X/z+1) ≪ R^{3/2}(X e^(−C₅√R)+1).
Choose C₅>C₆+1, sufficiently large compared to the exponent constant of the lower bound, and take X large; this is negligible in the overall count. All retained G=1 rows have exact minimum-depth colored profile and no ordinary low-rank square owner. The mismatch F≠0 forces an actual colored companion of d_q>R, with depth not divisible by3, as before. The small-prime roughness and m≡0 mod6 restrictions are retained. This completes the weighted superlogarithmic variant.

The extra order range comes from a sparse-product discrepancy estimate, not an assumed equidistribution of the full tame-period classes. No common-Wieferich low-rank square owner at prime height q>2R is removed in general, and no high-order square owner is ruled out.

## 5. Additional high-tame-order divisibility screens at the same anchor-free density

In the weighted superlogarithmic range and conclusion of Section 4, one may simultaneously impose the following further full-contact removal. Keep
    B=√(2R),     M_small=∏_{p≤B}p^floor(log(2R)/log p)
as above. Let P be ANY chosen menu of parent primes B<r≤R satisfying
    ∑_{r∈P}1/log r ≤ C_menu √R
for a fixed constant C_menu. The selected actual rows can additionally be required to have no prime factor q>3 with
    d_q | M_small r for some r∈P,
nor any prime factor q>3 with d_q|M_small. There is no separate bound on d_q or q in this additional divisibility family. It includes ranks potentially as large as r M_small, far beyond the unstructured tame-order cutoff R. The constants in the density lower bound may now depend on C_menu. This applies to ordinary and nonordinary primes alike. The unstructured low-order ordinary-square-owner removal, prime roughness and fresh noncube2 factor conclusions remain as stated.

Examples of admissible parent menus are all primes B<r≤B(log B)^2 (for R large, Chebyshev's bound gives the displayed budget), or any O(√R log R) primes in [R/2,R], chosen adaptively if desired. The latter permits individual rough parent factors near R.

Proof. For m a multiple of M_small, any q with d_q|M_small is absent since 4^m+3≡4 modq. In the other case d_q|M_small r with r∤M_small and r appearing to depth one in d_q; write d_q=k r, k|M_small. This r is unique within the menu. Compatibility with some such m forces (-3)^r≡1 modq because d_q divides r m. Hence q divides the fixed nonzero integer (-3)^r−1 and exceeds r. In fact the order of −3 is exactly r, since it divides prime r and cannot be 1 modulo q>3. Thus the number of possible *compatible* primes in the additional r-family is at most log|(-3)^r−1|/log r≪r/log r, independent of the possibly huge base order k r. Each such prime gives at most one forbidden residue of x_r=m mod r: the small tame coordinates are already pinned to zero modulo k. This forbidden value is nonzero, because x_r=0 would imply d_q|m and hence no contact.

Add these forbidden values to the existing unary contact bans on each chosen coordinate r. The old banned fraction is at most R/r²<1/2, and the extra fraction is O(1/log r), so the combined forbidden fraction is <3/4 for large R. All allowed domains continue to contain zero. Their total logarithmic density loss is
    O( R∑_{r>B}1/r² + ∑_{r∈P}1/log r )
      = O_{C_menu}(√R).
The same minimum-depth colored F from Section 2 still is a sum of unary functions, with F(0)≠0. The nonconstant-fiber argument again ensures ≥1/(2R) relative mismatches on the enlarged restrictions, so the independent-coordinate mean μ of the resulting G is at least exp(−O_{C_menu}(√R)).

In Section 4's product expansion include the additional forbidden values in U_r. The increment to S=∑κ_r/r is O_{C_menu}(√R), dominated asymptotically by the prior upper bound O(R^{3/4}/(log R)^{3/2}). The increment to ∑κ_r is O(∑_{r∈P}r/log r)=O_{C_menu}(R^{3/2}), which has the same logarithmic cost in the truncation error as before. Every additional restriction is unary on a prime r≤R; thus the weighted CRT proof for any further residue modulus on primes >2R is unchanged. The subsequent high-depth and ordinary-square q-adic sieve remains precisely the original one for the unstructured d_q≤R bank: no lifting constraints need be added for the supplementary family because its tame contacts have already been removed entirely. Taking the same R≤c(log X)^(4/3)(loglog X)^(2/3) with c made suitably small if needed, and choosing the tail cutoff constant for the new density bound, finishes the result.

Consequently these anchor-free rows avoid not only every ordinary repeated prime in the unstructured low-order range, but also these entire high-base-order, smooth-times-adaptive-prime families of actual factors. It remains possible for an arbitrary singleton owner to have an order outside all these tested families; this is not fixed-shift squarefree infinitude.
