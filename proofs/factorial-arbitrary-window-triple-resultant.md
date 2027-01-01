# Uniform actual factorial-owner count in arbitrary prime-dependent window banks

1 January 2027. The prior [average residue-multiplicity theorem](factorial-average-residue-multiplicity-resultants.md) already gives the full-band exponent for unit targets. The new scope is arbitrary fixed signed nonzero target menus, arbitrary window banks, and growing contact depth. This applies directly to originally unpaired actual contacts, not merely to a shared-owner subfamily. It uses the existing exact adjacent triple-resultant architecture ([adjacent triple-resultant proof](factorial-p2-collision-census.md)), strengthens its nonresonance argument to arbitrary fixed target ratios, and converts the triple count to a uniform incidence bound in arbitrary windows. It supersedes the arbitrary-real-slope width of [drift-aware rational-anchor notes](factorial-drifting-rational-anchor-real-slope.md) when there is no useful rationality. No generic original fixed-shift squarefree-infinitude conclusion.

Fix finite menu C of nonzero signed integer shifts and integer contact depth r>=1 (even growing with P). For every prime P<p<=2P prescribe arbitrarily at most K>=1 intervals of physical rows in [1,p-1], with total length of those intervals at most T>=1, T<=O(P). The intervals can vary entirely freely with p and be chosen even after seeing the actual contacts. Count distinct genuine contacts (n,p,c) where n lies in their union, c in C, and p^r|n!+c. Then uniformly
    <<_C (K+1) P/log P
       + (P T)^(4/5) (log(2T+2))^(1/5)/(r^(1/5) log P).             (1)
The convention for interval length is its real length/span; singleton intervals of length zero cause no issue since the K term handles them. For 1<=H<=P, one window |n-f(p)|<=H for any real function f gives T=2H,K=1, so in particular
    O_C(P/log P + P^(4/5) H^(4/5) (log(H+2))^(1/5)
                           /(r^(1/5) log P)).
For fixed depth r (ordinary r=1, square r=2), arbitrary such windows of width H=o(P^(1/4)log P), or K=o(log P) arbitrary windows of total length T=o(P^(1/4)log P), contain only o(P) contacts. More generally total length T=o(r^(1/4) P^(1/4)log P) suffices alongside K=o(log P). The actual row statement on X<=n<=2X, n<p<=C_0 n for a fixed C_0 follows by the finitely many dyadic prime bands P comparable to X. This counts single contacts without assuming the same prime ever has other hits; low-multiplicity primes are counted separately.

## 1. Adjacent rational-target resultants and finite resonances

For positive gap integers h,j and shifts c,d,e in C, define
    F(T)=c product_(i=1 to h)(T+i)-d,
    G(T)=d product_(i=1 to j)(T+h+i)-e,
    R_(h,j,c,d,e)=Res_T(F,G) in Z.
An actual triple of physical contacts at rows n,n+h,n+h+j with respective shifts c,d,e, all at depth r at the same exterior prime p, has F(n)=G(n)=0 mod p^r by exact cancellation of the p-unit factorials. All p considered are large, in particular p does not divide any of the fixed shifts or their nonzero differences. Thus each row has at most one shift label for a given p. We exclude the finitely many small primes once and for all.

Claim: R is zero for only finitely many choices of (h,j,c,d,e), uniformly as h,j range over all positive integers. This generalizes the exact nonresonance for signed unit ratios in the earlier collision note. To prove it, bound all |d/c|,|e/d| by a constant A>=2. At a common complex root T, put w=T+h. The two equations have absolute values
    |product_(i=0 to h-1)(w-i)|=|d/c|<=A,
    |product_(u=1 to j)(w+u)|=|e/d|<=A,
both nonzero. Some factor of each product has absolute value <=A (indeed <=A^(1/h) or A^(1/j)). Thus w is within distance A of some nonnegative integer i and some negative integer -u. In particular -A<=Re w<=A-1 and |Im w|<=A, so |w|<=2A independent of gaps. Let K_0 be a fixed integer >4A+4. For h>K_0, the factors with i>=K_0 have absolute values >=i-2A>=2, their product tends to infinity uniformly in this disk as h grows. If the bounded core factors for i=0,...,K_0-1 all have absolute value >=1/3, then the whole first product exceeds A for all sufficiently large h, uniformly. Thus if h is sufficiently large, w must lie within distance 1/3 of some nonnegative integer root in that core. Identical reasoning for G when j is large forces proximity within 1/3 of a negative integer. These two families of disks are disjoint. Consequently at least one of h,j is bounded by a fixed constant depending on C.

Now fix the bounded gap, and c,d,e: there are finitely many complex roots of its nonconstant marker. At each corresponding fixed w, the product for the other gap either becomes identically zero after some gap (if w hits a root of that block product), which cannot equal its fixed nonzero target, or tends in magnitude to infinity (fixed nonzero finite core times an unbounded factorial tail). Thus the other gap is also bounded when a common root occurs. This proves the finite-resonance claim with no assumption about signs or rational root levels.

For nonzero R the resultant product over all h complex roots alpha of F (with multiplicity) gives
    log(2+|R|) <<_C hj log(h+j+2).                                  (2)
Indeed each such alpha is within distance A of some integer -i,1<=i<=h, because |P_h(alpha)|<=A. Hence |alpha|<=h+A. Every factor alpha+h+u of G(alpha) has magnitude O_C(h+j+1), so log(2+|G(alpha)|)<<_C j log(h+j+2). The fixed leading coefficient contribution |c|^j to R is also within the displayed bound. This proves (2), valid even when some polynomial roots repeat.

## 2. Exact valuation counts distinct physical starts

Fix h,j,c,d,e with R!=0 and a prime p in the band. Let s be the number of distinct physical starts n of such triples at p, all with n+h+j<p. Then
    v_p(R)>=r s.                                                     (3)
This follows by the exact Sylvester determinant argument; record it here for general target shifts and arbitrary r. The integer starts are distinct modulo p (physical range), and s<=min(h,j) by the ordinary polynomial root bound, as c,d are p-units. In the free Z_p module of polynomials of degree <h+j, evaluate at these s actual starts. The evaluation map onto Z_p^s is surjective, because its minor on coefficients of 1,T,...,T^(s-1) is the unit Vandermonde determinant. The Sylvester map
    (A_0,B_0) -> A_0 F+B_0 G,
with deg A_0<j, deg B_0<h, has square matrix determinant equal to R up to sign. Every polynomial in its image evaluates into p^r Z_p^s at the s starts. Its image therefore has index at least p^(r s); the determinant index gives (3). This works also if F or G has repeated roots modulo p; no Hensel assumptions needed. If no triple has physical range then s=0 and nothing is counted.

Across all primes P<p<=2P, (3) and integer prime factorization of R bound the number of genuine triple starts for that gap-target combo by log|R|/(r log P). Sum (2) over 1<=h,j<=L and the finite menu, excluding resonances, to get
    total nonresonant short triple starts <<_C L^4 log(L+2)/(r log P).    (4)
For each prime, all resonant gap-target combos together contribute only O_C(1) genuine triple starts, regardless of the window choices: there are finitely many combos of bounded h,j, and at most min(h,j) physical roots per combo by the ordinary polynomial root bound. Multiplicity of a start for different gap choices is intentionally counted here.

## 3. Convert triple counts into arbitrary-window singleton incidence

Assign every distinct hit n at p in the union of its prescribed intervals to one interval containing it, so assigned hit sets are disjoint. Order the assigned hits within each interval. If an interval contains m hits, each run of three consecutive assigned hits gives a triple, and there are max(m-2,0) such runs. Summed over that prime's at most K intervals, the number of these triples is at least m_p-2K, where m_p is its total hit count. The sum of all successive-gap lengths within those ordered assigned sets is at most T (each telescopes to the span of its interval's extreme hits). Consequently at most T/L such gaps exceed L, affecting at most twice as many triples. Remove also the O_C(1) resonant triples for this p. Each remaining triple has both gaps <=L and is counted by (4). Because assigned hit sets are disjoint, the very same triple is not repeated across intervals. Thus, summing over p using the prime count bound, total actual contacts satisfy
    M <<_C (K+1) P/log P + T P/(L log P) + L^4 log(L+2)/(r log P)     (5)
for any integer L>=1. We only need L<=max(1,ceil(T)), so all marker height estimates are uniform, and physical triples automatically have h+j<p even if L approaches P.

Put A_0=(r T P/log(2T+2))^(1/5). For large P and T>=1, r>=1, A_0>=1. If A_0<=T take L=floor(A_0)>=A_0/2 (when T small bounded the trivial K and P/logP cover rounding). Then both last terms in (5) are bounded by a constant times (P T)^(4/5) log(2T+2)^(1/5)/(r^(1/5) log P) using L<=A_0 and log(L+2)<=log(2T+2). If A_0>T take L=max(1,ceil(T)), so the T/L term is O(P/log P), and since r P>T^4 log(2T+2) the L^4 term is also O(P/log P) (rounding costs only an absolute factor). This proves (1).

For T<=O(P), log(2T+2)<<log P. Dividing the second term of (1) by P gives O((T^4/(rP(log P)^4))^(1/5)); hence the stated density-zero condition. All counts are of genuine original rows below each prime, with the low-multiplicity baseline included. A full near-linear band corresponds to T of order P, far beyond the square-depth r=2 range covered, and is not ruled out. No fixed-shift squarefree-infinitude conclusion follows.

Attribution: the determinant valuation mechanism and unit-target adjacent coprimality in [adjacent triple-resultant proof](factorial-p2-collision-census.md) are prior results. The finite arbitrary-ratio resonance argument and conversion to uniform original singleton incidence in freely chosen window banks are the new corollary; no broad novelty claim about resultants or density sieves.

An exact diagnostic checked primes 29≤p<3000, the shift menu {−8,…,−1,1,…,8}, and depths 1, 2, 3 with consecutive hit gaps at most 12. In the respective depths, 932, 6, and 1 nonresonant triple starts satisfied the determinant valuation inequality; 422, 421, and 421 resonant starts were handled separately. This is a check, not a substitute for the proof.
