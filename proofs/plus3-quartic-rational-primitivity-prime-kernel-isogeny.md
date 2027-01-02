# Even +3 actual quartic: full rational primitivity, exact prime-kernel rank one and 2-isogeny Selmer ranks

2 January 2027, 09:00 pass. A new exact rational j=1728 result in parallel with the earlier j=0 prime parity-kernel Selmer theorem. No upper bound on the squarepart or owner heights. It gives a unique primitive rational generator and exact local owner saturation when the actual parity kernel is prime, hence exact same-kernel uniqueness in each even color. It does not exclude arbitrary isolated squareowners.

## 1. Quartic normalization and explicit rational point

Write the literal positive row 2^n+3=T z², T positive squarefree, n=4k+r even, r=0 or2. Put D=2^r, a=2^k, c=3/D and w=sqrt(T) z/sqrt(D). Then w²=a⁴+c. The actual T,z are odd and coprime3. For all large n, T≡3 mod8, and because n is even, T≡1 mod3, hence T≡19 mod24. In particular T≠1,3. Work on E_0:y²=x³−4cx. The point
 H=(2(w+a²),4a(w+a²))
lies on E_0 over Q(sqrt T). Its nontrivial quadratic conjugate is −H+S for S=(0,0): the product of the two x-coordinates is −4c, and the y-coordinate formula for adding S after negation gives exactly 4a(a²−w). Doubling H is therefore anti-invariant. Direct duplication yields x(2H)=w²/a² and y(2H)=±w(a⁴−c)/a³ (the sign is irrelevant and may be fixed by the doubling formula).

The quadratic twist E_T:y²=x³−4c T² x admits the actual rational point Q obtained from 2H by scaling x,y by T,T^(3/2):
   x(Q)=T² z²/(D a²),    y(Q)=± T² z(a⁴−c)/(sqrt(D) a³).
In particular x(Q)>0 and x(Q+S)=−12 a²/z²<0. Its canonical height is
   hat h(Q)=2k log2+O(1),                               (1)
uniformly across T and both even colors. Indeed normalize back to E_0; x(Q)/T=a²+c/a² has reduced rational denominator D a² and numerator D a⁴+3 (odd), giving height 4k log2+O(1), and apply the fixed-curve height comparison. In particular Q is non-torsion for all sufficiently large n.

We use the standard eventual torsion fact E_T(Q)_tors={O,S}: normalize to the two fixed curves E_0 over quadratic fields Q(sqrt T). By bounded-degree Northcott their total torsion set is finite. For any rational original surviving torsion point, its normalized representative is negated by the nontrivial quadratic involution. If it is not 2-torsion, its y-coordinate is nonzero and lies in Q(sqrt T) but not Q (the negation changes its sign), determining that quadratic field uniquely. Thus only finitely many T can carry extra torsion. Each such fixed T occurs in finitely many rows by the standard fixed S-unit equation (or Siegel on the fixed genus-one integral quartic model). Finally E_T has precisely rational 2-torsion S because the other roots involve sqrt3, not rational. This proves the eventual assertion uniformly.

## 2. Complete free rational primitivity for every actual even row

We first exclude divisibility by2 modulo torsion. Suppose Q=2R. Normalize R to anti-invariant R_0 on E_0 over Q(sqrt T); then 2(H−R_0)=0. Since c=3 or3/4 and T≠3, the only 2-torsion of E_0 over Q(sqrt T) is O,S. Thus W=H−R_0 is 2-torsion fixed under quadratic conjugation. But conjugating gives τW=−W+S=W+S, contradiction. The alternative Q+S=2R is impossible over the reals: its x-coordinate is strictly negative, whereas for any non-torsion real R on E_T,
   x(2R)=(x(R)²+4cT²)²/(4 y(R)²)>0.
This proves 2-indivisibility modulo eventual torsion.

For odd prime ℓ, we show directly that the local formal group at2 prevents divisibility. Put b=−4cT². The short integral model y²=x³+b x has v_2(b)=0 for r=2 and 2 for r=0, and v_2(discriminant)=6+3v_2(b). It is minimal in both cases. For valuation0 this follows from discriminant valuation6<12. For valuation2 the only possible reduction of discriminant would scale by u=2. A standard admissible integral coordinate change with shifts R,S_1,W (integers in Z_2) would require
   (3R−S_1²)/4∈Z_2, W/4∈Z_2,
   (b+3R²−2S_1W)/16∈Z_2.
If S_1 even then R divisible4 and W divisible4, so all terms except b in the last numerator are divisible16, impossible as v_2(b)=2. If S_1 odd then R odd and the last numerator odd, again impossible. The standard integral-minimality criterion permits such integral shifts for a reduced integral target, so no scaling. Both models have additive reduction at2 (the reduced cubic has a unique repeated tangent at its singular point), and E_0-local nonsingular quotient modulo formal subgroup has size2. Here E_{T,1}(Q_2) denotes the usual formal kernel, not the earlier fixed curve E_0.

There is no rational local 3-torsion. The x-coordinate of a nonzero 3-torsion point must satisfy ψ_3(x)=3x⁴+6b x²−b²=0. It is nonzero; comparing the three valuations forces v_2(x)=v_2(b)/2, since below/above this value the unique minimum is the first/last term. Write x=2^(v_2(b)/2)u, b=2^v_2(b) b_0, u,b_0 units. Then b_0=−3T², and the divided equation is 3u⁴+6b_0u²−b_0²=0. For an odd T, b_0≡5 or13 mod16, b_0²≡9, u²≡1 or9, u⁴≡1; the expression is always 8 mod16, contradiction. The component group of an elliptic curve with additive reduction has order at most4, hence the full quotient E_T(Q_2)/E_{T,1}(Q_2) could only have odd order factor3. If that factor occurred, a 3-torsion quotient element could be lifted and corrected to actual 3-torsion because multiplication by3 is bijective on the 2-adic formal kernel. We have just excluded this. Thus the quotient is a 2-group.

If Q is ℓ-divisible modulo torsion, ℓ odd, absorb the 2-torsion correction to arrange Q=ℓ R. The actual Q has v_2(x(Q))=−2k−r<0, so is in the formal kernel. Since the quotient above is a 2-group, R also lies in the formal kernel. Multiplication by ℓ on the integral formal parameter has unit derivative ℓ and preserves every positive parameter valuation, so v_2(x(R))=v_2(x(Q))=−2k−r. The normalized x(R)/T has the same denominator valuation, implying
   hat h(R) ≥ k log2−O(1)
by fixed-curve height comparison. But (1) and division imply hat h(R)=hat h(Q)/ℓ²≤(2/9)k log2+O(1), contradiction for all large k, uniformly even when ℓ varies. Therefore Q is completely primitive in E_T(Q)/tors for all sufficiently large actual even rows, with no bound on T or z.

## 3. Exact rational rank and isogeny Selmer images for prime actual T

Now suppose T=q is prime. As noted q≡19 mod24; in particular q≡3 mod8, q≡7 mod12, and (3/q)=−1. For E:b=−3q² or−12q², and its rational 2-isogenous E':b'=−4b=12q² or48q², use the standard 2-isogeny descent for a curve y²=x³+B x. Its squareclass image α consists of x-coordinate classes and the class B for S. It is contained in the everywhere locally soluble homogeneous spaces
   V²=d U⁴+(B/d)W⁴,
where signed squarefree d divides B and U,W are coprime integers locally (one a unit at each prime); this also describes the appropriate isogeny Selmer upper bound. The rank formula is 2^rank=|α(E)||α(E')|/4. We now show directly the local candidate sets
   E: {1,−3},               E': {1,3,q,3q}.              (2)

For E, d containing q is impossible: write d=q d_1, B/d=q B_1. Both coefficients have q-valuation1. A local square forces U,W both q-units and d_1 U⁴+B_1 W⁴≡0 modq, hence −B_1/d_1 is a quadratic residue. But −B_1/d_1 has Legendre symbol (3/q)=−1, contradiction. Thus d is in ±{1,2,3,6}, restricted to divisors of B. If B=−3q² then ±1,±3 only; d=−1 or3 gives both coefficients ≡3 mod4, impossible with at least one of U,W odd. If B=−12q², d=−1 or3 gives one odd coefficient ≡15 or3 mod16 and the other ≡12 mod16 (q²≡9 mod16), impossible since fourth powers are 0 or1 and square residues 0,1,4,9 mod16. For d even, both coefficients have valuation1, so both U,W must be odd; otherwise RHS has valuation1. If d=2 or−6 the sum of coefficients is 12 mod16, impossible. For d=−2, B/d=6q², and q²≡9,25,41,57 mod64; odd fourth powers mod64 are 1,17,33,49. The RHS −2 U⁴+6q² W⁴ is therefore 20 or52 mod64, neither a square. For d=6, B/d=−2q², the same two residues follow directly from the listed q² and fourth-power residues (or from multiplication by the torsion class of B in the local isogeny image subgroup). This leaves exactly the E upper set in (2).

For E' positive, d must be positive by real place. It is in {1,2,3,6,q,2q,3q,6q}. If B'=12q² and d even, both coefficients have valuation1, forcing U,W odd. Write d=2d_1 with d_1∈{1,3,q,3q}. Since q≡3 mod8, d_1 and 3q²/d_1 are one each 1 and3 mod8; RHS then 8 mod16, not square. If B'=48q² and d even, the coefficients have valuations1 and3; whenever U is odd their sum mod16 has valuation1, and whenever U even and W odd the value is 8 mod16. Both impossible. This proves (2) as an upper bound.

Now the actual Q is non-torsion, so rank≥1. Formula 2^rank=|α(E)||α(E')|/4 and (2) imply rank≤1, hence rank exactly1, both upper sets attained and the associated isogeny Selmer upper sets attained as well. No analytic rank, root number conjecture, or BSD assumption is required. In particular the respective isogeny Selmer defects (quotients by images) are trivial. This also forces Sha(E)[2]=0: the standard exact sequence of the two dual isogenies maps Sha(E)[2] into the dual-isogeny kernel on Sha(E') with kernel the first isogeny kernel on Sha(E), and both these kernel groups vanish by the attained images. Thus no nonzero 2-primary torsion in Sha(E) either.

## 4. Exact actual local saturation and uniqueness

For prime actual T, by rank-one and full primitivity the free rational Mordell–Weil group is generated by Q (equivalently P=Q+S). At each repeated prime p|z, p≥5, the actual P has x(P)=−12a²/z², with valuation exactly −2v_p(z) irrespective of whether p divides T. Thus P is formal with exact parameter depth e=v_p(z), on the short integral model minimal at such p (coefficient valuation0 or2). The formal log is isometric at p≥5 on the integral formal subgroup. Every non-torsion rational point is mP+τ with τ∈{O,S}; S is not in the formal subgroup at p≥5, so those in the formal subgroup have τ=O and log valuation≥e, with e attained. Its closure under log is exactly p^e Z_p. The same rank-one statement for the actual Q at2 holds at formal depth k+r/2, with the exact parameter valuation and no odd division demonstrated above (no use of a 2-adic logarithm at depth1 is needed).

Finally a fixed prime T permits at most ONE sufficiently large actual row in each even color r=0,2 across all exponents, not merely one per dyadic window. Two such rows yield primitive generators Q,Q' of the same rational rank-one curve, so Q'=±Q+τ. If τ=S, its x is negative, while both actual x are positive, impossible. Hence x(Q')=x(Q). But x(Q)/T=a²+c/a² is strictly increasing for a>c^(1/4), forcing a'=a and the same row. This is an exact actual cofactor multiplicity result at arbitrary height.

These are necessary arithmetic constraints on the parity kernel and full erased part. They leave composite kernels and arbitrary isolated prime owners unrestricted; even prime T with a squareowner is not contradicted by the rank-one or local saturation statements.

## 5. Odd colors: complete primitive point, exact prime-kernel rank one at n≡1 mod4

The positive +3 result in §§1–2 extends to all four colors; at prime T the same rank-one conclusion extends to n≡1 mod4, covering a prime-exponent color. At n≡3 mod4 we get an unconditional upper bound 2 on rational rank, not an exact rank assertion.

Write n=4k+r, 0≤r≤3, D=2^r, a=2^k as before. In a general common normalization put U=sqrt(D) a and w=sqrt(DT) z, so w²=U⁴+3D. On E_0:y²=x³−12D x the same map
   H=(2(w+U²),4U(w+U²))
is defined over K=Q(sqrt(D),sqrt(T)). When r is odd K is biquadratic (T odd, T≠1) with involutions τ_T flipping sqrt T alone and τ_D flipping sqrt D alone. Then τ_T H=−H+S exactly as before; under τ_D, w and U both negate, giving τ_D H=H+S by the same addition formula. Hence 2H is invariant under τ_D and anti-invariant under τ_T. For even r use only τ_T. In all four cases its quadratic twist is rational on the curve y²=x³−12D T²x, with
   x(Q)=T² z²/a²,  y(Q)=±T² z(Da⁴−3)/a³,
as follows by the exact same duplication formula x(2H)=w²/U², y(2H)=±w(U⁴−3D)/U³. For r≥2 scale x by 1/4 and y by 1/8 to the integral curve with coefficient −12D T²/16; for r=0,1 keep the model. The even r=2 normalized curve and point then agree exactly with §1. For odd r the minimal candidates are b=−24 T² (r=1) and b=−6 T² (r=3). The positive x of Q and negative x of Q+S follow immediately (before scaling, x(Q+S)=−12D a²/z²). Fixed-curve height comparison again gives (1), since normalized x(Q)/T is D a²+3/a² before any fixed scaling, of height 4k log2+O(1).

All free rational primitivity now follows by the same two obstructions. At 2-divisibility, if Q=2R, undo the rational model scaling and untwist R to R_0, anti-invariant under τ_T and invariant under τ_D. Then W=H−R_0 is 2-torsion over K. The nontrivial x-roots involve sqrt(3D). For odd r the quadratic subfields of K are exactly Q(sqrt2),Q(sqrt T),Q(sqrt(2T)); none is Q(sqrt6) since T odd squarefree and coprime3. Thus W can only be O,S, fixed by τ_T, contradicting τ_T W=W+S. The negative real x obstruction again excludes Q+S=2R. Eventual torsion is C2 by exactly the bounded-degree fixed-curve argument in §1, now for the four fixed normalizations. For odd divisibility at2, the normalized short model has coefficient valuation v=3 or1 in odd colors. It is minimal: if v=1, discriminant valuation9<12; if v=3, admissible scaling by2 is impossible by the same congruences as §2 for any v<4. Both reduced cubics are additive. Local 3-torsion would force v_2(x)=v/2 by ψ_3 term valuations, impossible for odd v. The local quotient by E_1 is therefore again a 2-group. Q is formal at exact parameter depth k for r=1 and k+1 for r=3, by its explicit reduced denominator. Every odd division has the same local depth and canonical-height contradiction as §2. Consequently Q is fully primitive modulo torsion in all colors, uniformly for every actual T.

Now T=q prime and n odd entails T≡3 mod8 and T≡2 mod3, so q≡11 mod24. Thus (3/q)=+1, (2/q)=−1 and (6/q)=−1. The 2-isogeny candidate sets for odd colors are:
   r=1: E, b=−24q²: {1,−6};   E', b'=96q²: {1,6,2q,3q};
   r=3: E, b=−6q²: {1,3,−2,−6};   E', b'=24q²: {1,6,2q,3q}.    (3)
We prove these as local upper bounds (no claim that the r=3 sets must all be attained).

The isogeny Selmer squareclasses form a group containing the torsion class B, locally at every place. We may therefore discard a paired class d[B] whenever d is excluded at any place; this is a group argument, not an assertion that the two specific integral quartic equations are interchangeable by literally swapping variables while ignoring square factors. For each E, if d contains q, the same q-adic argument as §3 would force (6/q)=+1, impossible. The remaining signed squarefree classes ±{1,2,3,6} are paired under the torsion class −6 as (1,−6),(−1,6),(2,−3),(−2,3). For B=−6q², d=−1 gives other coefficient 6q²≡6 mod16 and d=2 gives other coefficient −3q²≡5 mod16. The fourth-power residues 0 or1 and at least one unit exclude both. Thus only 1,−6,−2,3 remain. For B=−24q², d=−1 gives other coefficient 24q²≡8 mod16, impossible; d=−2 gives 12q²≡12 mod16, impossible. Class d=2 is excluded at q: if U is a unit then N²≡2U⁴ modq nonsquare, so U divisible q and W a unit; dividing the equation by q² then gives square class −12 modulo q, whose Legendre symbol (−3/q)=−1. This leaves only 1,−6.

For each E' the sign is positive and the pairs under the torsion class6 are (1,6),(2,3),(q,6q),(2q,3q). Exclude d=2 for B'=24q² by the mod16 coefficients 2,12; one or both odd U,W always gives a nonsquare. For B'=96q² and d=2, U odd gives valuation1 so U even,W odd. Dividing by16 gives the necessary square equation with RHS 2(U/2)^4+3q² W⁴, which is 11 or13 mod16 (q²≡9 mod16), impossible. Exclude d=q for both duals: U odd gives RHS ≡q≡3 mod8, impossible. Then U even,W odd. For B'=24q², valuations of qU⁴ and24qW⁴ give odd minimum3. For B'=96q², if U divisible4 then odd minimum5; otherwise divide by16, giving q((U/2)^4+6W⁴)≡7q≡5 mod8, impossible. Thus both duals have the indicated upper set.

As before actual Q non-torsion and the rank formula force rank exactly1 and both isogeny Selmer images attained in r=1, so Sha(E)[2∞]=0 as in §3. In r=3 the only unconditional conclusion from the upper sets is 1≤rank≤2 (there may be a Selmer defect; we do not equate parity of the Selmer group with proven Mordell–Weil rank). Thus prime parity kernels in n≡1 mod4 have exact same-color uniqueness and exact all-owner depth saturation as in §4. In that proof the x of P=Q+S is changed only by fixed powers of 2 from −12D a²/z², irrelevant at actual p≥5; x(Q)/T is strictly increasing in a for every fixed color. These statements hold at prime exponents n≡1 mod4 without an upper bound on q, z or the owner size. They do not exclude arbitrary isolated owners, or arbitrary prime parity kernels in the remaining r=3 color.


## 6. Actual owner exclusion on quartic-image prime kernels, and ninth-power geometric repulsion

This is an actual cofactor exclusion rather than only a rank statement. Suppose the original +3 row N=2^n+3=Tz² has one of the rank-one colors r=0,1,2 (n=4k+r) and T=q prime. More generally the theorem below holds for ANY actual T in any color if its rational quartic twist rank is exactly one. Put D=2^r,a=2^k. Consider ALL positive coprime integral u,v and positive integral w satisfying
   M=D u⁴+3v⁴=T w².                                    (4)
No restriction on prime factors of u,v,w, and they need not be powers of the original base. Then exactly one of the following occurs:
   (i) (u,v,w)=(a,1,z), giving M=N;
   (ii) M ≥ c N^9                                      (5)
for a positive constant c independent of T,N,u,v,w (fixed across the four colors). More precisely in the second case there is an odd integer m with |m|≥3 and
   log M = m² log N + O(m²+1).                          (6)
In particular, if the actual prime parity kernel q itself belongs to the positive binary quartic image q=D u⁴+3v⁴ for coprime u,v, then z=1 for every sufficiently large actual row in the matching color. This excludes ALL actual erased squareowners in that literal profile, including arbitrarily large isolated p² with arbitrary p (the assertion is conditional on the indicated cofactor image, not a global claim that all q belong to it).

Proof: substitute A=u/v and Z=w/v² into the quartic construction of §5, since D A⁴+3=T Z². The same anti-invariant map with U=sqrt D A and w_0=sqrt(DT) Z gives the rational point Q' on the identical twist (with the same model scaling if r≥2). It has positive x, and Q'+S has negative x. It is non-torsion for all original sufficiently large rows, since the rational torsion group on this T is {O,S} and Q' has nonzero x. The entire proof of nondivisibility by2 modulo torsion in §5 applies unchanged: it uses only the field Q(sqrt D,sqrt T), the anti- and plus-torsion conjugation identities for H, and the negative x obstruction to doubling Q'+S. It does NOT require A dyadic, integral, or large. Thus Q' is not an even multiple in the rational free group.

Normalize the x-coordinate by division by T and undo any fixed scaling. Then
   x(Q')/T = D A²+3/A² = M/(u²v²).
The rational height equals log M+O(1), uniformly. Indeed M≥2sqrt(3D) u²v², so the numerator dominates the denominator; coprimality gives gcd(M,u²v²) dividing 3D (a prime dividing u cannot divide v and its valuation in M is capped by that in 3, or vice versa by that in D, unless its valuation in the denominator is already smaller; explicitly min(v_p(M),2v_p(u))≤v_p(3) for p|u and likewise ≤v_p(D) for p|v). Fixed scaling affects height by O(1). Consequently fixed-curve comparison gives hat h(Q')=(1/2)log M+O(1), while the actual hat h(Q)=(1/2)log N+O(1).

By the complete rational primitivity of Q and rank one, Q'=m Q+τ for some nonzero integer m and τ∈{O,S}. By the just-proved 2-indivisibility, m is odd. If |m|=1 then τ=S would give a negative x for Q' because x(Q)>0 and adding S multiplies its reciprocal by the negative curve coefficient. Therefore τ=O and x(Q')=x(Q). The corresponding identity
   D A²+3/A² = D a²+3/a²
factors as (A²−a²)(D−3/(A²a²))=0. The second factor cannot vanish because 3/D is not a rational square. Thus A=a, and coprime positive u,v imply u=a,v=1. Equality (4) then forces w=z, giving (i).

Otherwise |m|≥3. Canonical height is exactly quadratic and unchanged by torsion, so the two comparison formulas give (6). For uniform (5), choose a fixed C with |hat h(Q)−(1/2)log N|, |hat h(Q')−(1/2)log M|≤C. Then for all original sufficiently large N,
   (1/2)log M+C ≥ m²[(1/2)log N−C] ≥ 9[(1/2)log N−C],
hence log M≥9 log N−20C, as needed. If q itself admits (4) with w=1, then M=q≤N, ruling out (ii) for large N and forcing z=1 in (i). More broadly ANY alternate coprime representation with M≤N^(9−ε) is impossible for every fixed ε>0. This is a global repulsion condition for the actual parity kernel, substantially beyond same-dyadic-row multiplicity; it does not assume additional smallness of any isolated owner within the excluded quartic-image sector.


## 7. Exact simultaneous owner-depth inheritance by ALL alternative coprime quartic solutions

Under the rank-one hypothesis of §6, strengthen Q'=mQ+τ to Q'=mQ exactly, for every (4) regardless of height. The real locus of y²=x³+b x with b<0 has two components: the identity (unbounded) component consists of O and points x≥sqrt(−b), whereas the compact component has −sqrt(−b)≤x≤0. Both Q and Q' have positive x and hence lie in the identity component; all mQ do also. S=(0,0) belongs to the other component, so τ=S is impossible for any m, not merely |m|=1. Therefore Q'=mQ, m odd by §6, and
   P'=Q'+S=m(Q+S)=mP.
For every actual erased prime p|z, necessarily p≥5 (T,z coprime6). The actual P is formal with exact log valuation e=v_p(z), as in §4; this uses the minimal short integral model at p, whose coefficient has valuation0 or2 depending on p|T. Multiplication by the nonzero integer m gives exact formal log valuation e+v_p(m), since the formal log at p≥5 is a group homomorphism isometric on the entire integral formal subgroup. Thus v_p(x(P'))=−2(e+v_p(m)). But the explicit coordinates from (4) give, before the fixed scaling,
   x(P')=−12D u²v²/w².
Consequently w has positive p-valuation larger than v_p(u)+v_p(v). In (4), if p divided exactly one of u,v then M would be a p-unit, impossible since p|w. Both cannot be divisible by coprimality. Hence both are p-units and the exact depth identity becomes
   v_p(w)=v_p(z)+v_p(m)       for EVERY prime p|z.        (7)
In particular z|w simultaneously. Therefore even one alternative coprime quartic representation of the same T in the same color with w NOT divisible by an actual erased prime p would rule out that p on the original dyadic row, at arbitrarily large heights on either side. The quartic-image exclusion w=1 in §6 is a direct special case without needing the height gap. The owner transfer is global over all rational parameters and gives exact depth increase precisely by v_p(m), rather than only inequality or prime-to-index local saturation.

This does not assert that such a representation omitting p must exist for an arbitrary actual T: the rational point construction gives a single primitive generator and its odd multiples, whose owner depths all inherit the original. Indeed (7) explains the exact obstruction to finding another rational quartic point with smaller squarepart in this rank-one family.


## 8. Weighted quartic images of the actual cofactor, including moving coefficients

The rank-one owner inheritance in §7 holds for a larger weighted family. Let L,M be positive integers with L M=3D c_0⁴ for some positive rational c_0, and require gcd(L,T)=1. Let u,v coprime positive integers and w positive integer satisfy
   L u⁴+M v⁴=T w².                                     (8)
The coefficients may vary with the row or the representation. Then every actual erased p|z obeys the exact identity
   v_p(w)=v_p(z)+v_p(m)+v_p(c_0)+v_p(u)+v_p(v),            (9)
where m is a nonzero odd integer. In particular z|w as before. This gives the actual pointwise exclusion: if the actual rank-one parity kernel q is prime and itself is any such positive weighted quartic image q=L u⁴+M v⁴ with LM/(3D) a positive rational fourth power, then z=1 for every sufficiently large original row (r=0,1,2 unconditionally for prime T). The gcd condition is automatic here since L<q. For a fixed coefficient split LM=3D this gives all finitely many positive divisor choices L, not just the original D.

Proof: on the curve y²=x³−4LM x use exactly the quartic map with U=sqrt L·u/v, w_0=sqrt(LT)·w/v². Its square relation is w_0²=U⁴+LM. Work over Q(sqrt L,sqrt T). Since T is nontrivial squarefree and gcd(L,T)=1, sqrt T does not belong to Q(sqrt L), so the quadratic involution τ_T exists and fixes sqrt L. The same τ_T H=−H+S identity holds. If L is nonsquare, the other involution sends H→H+S as in §5. Since LM=3D c_0⁴, the nonrational 2-torsion involves sqrt LM=c_0² sqrt(3D), whose rational squareclass is supported on 2 and 3. If that root lies in Q(sqrt L,sqrt T), it must already lie in Q(sqrt L): otherwise its squareclass would be T or L T, impossible since any odd prime dividing T is ≥5 and does not divide L. Thus τ_T fixes every available 2-torsion point. The anti-invariant argument of §5 still excludes 2-divisibility of the twisted double Q' modulo eventual rational torsion (negative x excludes the S correction).

After twisting by T, scale x by 1/c_0² and y by 1/c_0³ (and the same fixed normalization for r≥2) to the identical rational rank-one original curve. So Q'=mQ for odd nonzero integer m, by the real-component argument. The torsion translate P'=mP has, before the fixed normalization,
   x(P')=−12D c_0² u²v²/w² .
At every actual erased p≥5, its exact formal depth is v_p(z)+v_p(m), hence the displayed valuation identity (9). Because L,M are positive integers and p∤3D, the product identity gives 4 v_p(c_0)=v_p(LM)≥0; all extra terms on the right of (9) are nonnegative. Thus z|w simultaneously. No coefficient-size hypothesis or prime-to-owner supposition on L,M was needed. If w=1, the original squarepart is necessarily trivial. The gcd condition matters for moving coefficient fields, and is not silently dropped for arbitrary composite T. As in §7 we do not claim the existence of such an alternative representation for every T.


## 9. Rank-two prime-kernel color r=3: pointwise quartic-image owner exclusion up to the cubic scale

The unresolved upper-rank-two case for prime T=q at n≡3 mod4 still admits a genuine owner restriction without assuming rank one. There is a fixed c_1>0 such that, if q itself is the matching binary quartic image q=8u⁴+3v⁴ with coprime positive u,v, then every sufficiently large actual row n≡3 mod4 satisfies
   z=1   or   z≥c_1 q.                                  (10)
Thus any actual squarepart 1<z<c_1 q, including singleton p^e in that interval, is excluded in this concrete cofactor sector. Since N=qz², the condition z<c_1 q covers z<c_2 N^(1/3) for a fixed c_2. More generally every alternative coprime quartic representation M=8u⁴+3v⁴=q w² of the same actual q is either identical to the original (u,v,w)=(a,1,z), or satisfies
   z w ≥ c_1 q.                                         (11)
Unlike the rank-one ninth-power gap, this is a rank-two lower bound and does not assert all-owner transfer. The proof uses the exact isogeny Selmer upper sets and a sharper prime-kernel canonical-height floor.

**Prime-kernel height floor.** On every one of the four minimal rational quartic twists in §§1 and5 with actual prime q, the coefficient is b=−B q² with B=12,24,3,6 respectively (r=0,1,2,3). At such q, (B/q)=−1: for even n, q≡19 mod24 and (3/q)=−1; for odd n, q≡11 mod24 and (6/q)=−1. Any non-torsion rational point R has nonzero x, and cannot have v_q(x(R))=1. Indeed x=q t for a q-adic unit t would give
   y²=q³ t(t²−B),
of odd valuation3, contradiction. Thus the normalized x(R)/q has NONZERO q-valuation and its rational logarithmic height is at least log q (numerator or denominator divisible by q). Fixed-curve comparison gives, uniformly for every non-torsion rational point,
   hat h(R)≥(1/2) log q−C.                              (12)
More generally for arbitrary composite actual T the same valuation argument applies separately at every prime q|T with (B/q)=−1. These primes are exactly q≡3 mod4 among actual q|T because D a⁴≡−3 modulo q implies (−3D/q)=1 and B has squareclass 3D. If T_- is their product, log height of normalized x(R)/T is at least (1/2)log T_- (the contributions may split between numerator and denominator). Thus the analogous unconditional floor is (1/4)log T_-−C. We need only the stronger single-prime case (12) here.

**Rank-two congruence.** Work now with r=3 and prime actual q. If rank=1 all of §§6–8 already apply. Otherwise rank=2 by (3), so the rank formula forces both local upper sets in (3) to be attained and in particular |α(E)|=4. The rational group modulo 2E(Q) has order 2^(rank+1)=8 (eventual torsion C2). The x-coordinate squareclass homomorphism α(E) factors through E(Q)/2E(Q); its kernel therefore has order2. Both actual Q and every alternate Q' from (4) have rational-square x-coordinate (the fixed normalization scales by a square), hence both lie in this kernel. Both are nonzero modulo 2E(Q), indeed they are not divisible by 2 even modulo torsion by the earlier anti-invariant argument. They consequently represent the SAME nonzero element of the kernel. It follows that Q+Q' and Q−Q' are both in 2E(Q), not merely modulo torsion.

If the rational points satisfy Q'=±Q, their x coordinates coincide, and the same factorization as in §6 gives A=u/v=a (the only other candidate A²=3/(D a²) is nonsquare rational), forcing the identical representation. If one of Q±Q' is torsion, the same conclusion holds: Q,Q' have positive real x and lie in the identity component, whose only rational torsion point is O, so Q'=±Q. Otherwise choose the sign with smaller canonical height; the parallelogram law gives
   hat h((Q±Q')/2)≤(hat h(Q)+hat h(Q'))/4.
The indicated half is a genuine non-torsion rational point by the congruence. Using (12) and the height comparison formulas from §6 gives
   (1/2)log q−C ≤ ((1/2)log N+(1/2)log M+O(1))/4,
or log(N M)≥4 log q−O(1). Because N=qz²,M=q w² this is exactly (11) with a uniform fixed positive c_1. Taking w=1 proves (10). In particular two different positive coprime representations of a sufficiently large prime q itself (z=w=1) are impossible on such a rank-two actual kernel. All arguments require an actual row with prime T and the established rank upper bound, not arbitrary prime q or an arbitrary fixed quartic field.

This is a pointwise isolated-squarepart exclusion for the specified quartic-image profile in the rank-two residue class, complementary to the stronger all-height rank-one exclusions above. No claim is made that every actual q belongs to that quartic image, or that arbitrary singletons with more general true cofactors are excluded.


The rank-two estimate also holds for the moving weighted quartic family of §8. In that setting c_0 is necessarily a positive integer (for r≤3 every prime valuation of 3D is <4, so a denominator in c_0 would make LM nonintegral). Before the fixed color scaling, normalized x(Q')/q is V/(c_0²u²v²), where V=L u⁴+M v⁴=q w². AM–GM gives V≥2sqrt(3D)c_0²u²v², so hat h(Q')≤(1/2)log V+O(1) uniformly even with moving coefficient height (we only need an upper bound; a gcd may reduce the height). Its x-coordinate is a square rational, and §8 proves its 2-indivisibility modulo torsion under the stated gcd(L,T) condition independently of rank. Thus the same kernel comparison and parallelogram give either z w≥c_1 q or Q'=±Q. In the latter case the exact local identity (9) still follows since P'=±P with m=±1, yielding z|w. In particular if the prime cofactor q itself belongs to ANY positive weighted quartic image q=L u⁴+M v⁴ with LM/(3D) a rational fourth power, then gcd(L,q)=1 automatically and the rank-two conclusion (10) still holds. This extends the actual small/intermediate owner exclusion at r=3 to the same weighted coefficient menu as the rank-one results, without any bound on coefficient sizes.


## 10. Global at-most-two actual rows per color for ANY rank-at-most-two parity kernel

The remaining prime-kernel r=3 rank upper bound also yields a uniform complete multiplicity theorem, using a named elliptic-log linear-form theorem in addition to the elementary dyadic gap. For every sufficiently large actual +3 row, fix its color r and parity kernel T. If the rational quartic twist E_T of that color has rank at most two (in particular for every actual prime kernel by §§3,5), then at most TWO sufficiently large actual exponents in that color can have the same T, across all heights. At rank one we already have at most one. The cutoff is uniform in T and all four colors; it does not require a polynomial cofactor cap.

Suppose there are three distinct actual rows n1<n2<n3 in the same color, all sufficiently large, and denote their primitive Q_i. Every pair is independent modulo torsion: if dependent, by their complete free primitivity (§5) they would agree up to sign and torsion; since positive x lies in the real identity component, the torsion correction S is impossible, and equality of x forces the same exponent by strict monotonicity. Therefore rank is exactly2. Write the free-lattice relation
   I Q3 = A Q1+B Q2+τ,
I=[E_T(Q)_free : Z Q1+Z Q2] positive and A,B nonzero integers (if A or B zero a pair is dependent). Their sizes are bounded by a fixed polynomial in 1+n3, and I by a fixed polynomial in 1+n2, uniformly in T. To justify this explicitly, normalize to the fixed E_0 of the color over the degree-two field Q(sqrt T). All nonzero free rational points then have a uniform positive canonical-height lower bound by bounded-degree Northcott, so the free rank-two lattice covolume in the Euclidean norm squared equal to canonical height is uniformly bounded below by Minkowski. Full coordinate determinants of two vectors are bounded by their Euclidean parallelogram area divided by that covolume. Cramer's minors give I=O(1+n2), |A|,|B|=O(1+n3), since the actual heights are O(n_i) uniformly. The torsion τ is O: all three actual Q_i are formal at2 for sufficiently large n_i, and the only other rational torsion point S=(0,0) is not in the formal kernel.

First obtain an upper bound n3 ≤ (1+n2)^C_2. Normalize all points to the fixed E_0 over the same Q(sqrt T) as above. Their positive unbounded real x-coordinates approach infinity and their small real elliptic logarithms η_i are nonzero and of size O(2^(-k_i)), where k_i=(n_i−r)/4. This follows from x(Q_i)/T=D 2^(2k_i)+3·2^(-2k_i) before any fixed scaling, and the local elliptic logarithm t+O(t²) with t=−x/y near O. The normalized real period lattice has fixed real generator ω. The exact group relation gives
   0≠ I η_3 = A η_1+B η_2+C_0 ω
for an integer C_0 of polynomial size in 1+n3 (the bound follows from the fixed periods and bounded η_i). No assumption that the right hand side is already in a fundamental interval is needed; the integer period term is explicit.

Use Sinnou David, [Minorations de formes linéaires de logarithmes elliptiques](https://www.numdam.org/item/10.24033/msmf.376.pdf#page=11), 1995, Théorème 2.1, whose statement was checked in the primary source. Its nonzero linear-form bound on at most three complex elliptic logarithms (one may be a period since it explicitly permits the point at infinity) applies over number fields of bounded degree, with the fixed E_0 parameter h constant. In its notation choose log V_i=C(1+n2) for all the at most three logs (heights O(n2), logs bounded, period height zero), log B_David=C'(1+n2+log(2+n3)) so the coefficient heights and D_field log B_David≥log V_i hold, and its parameter E=e (admissible by taking C large). Here D_field≤2 is the number-field degree, not our fixed color D. This yields the deliberately loose uniform lower bound
   −log |A η1+B η2+C_0 ω|
      ≤ C (1+n2)^3 (1+n2+log(2+n3))
          [1+log(1+n2+log(2+n3))]^4 .
If the period coefficient is zero the theorem with two logarithms is even stronger; this bound still holds. The left side is at least c n3−O(log(2+n2)) because I≤C(1+n2) and |η3|≪2^(−k3). The inequality implies n3≤C'(1+n2)^10, say: if n3 grows beyond (1+n2)^10 then n2^3≤n3^0.3, the next factor is O(n3^0.125) and its fourth logarithm power is O(n3^0.125), contradicting the linear lower bound for large n3. Thus in the original lattice relation log(2+|A|+|B|+I)=O(log(2+n2)), uniformly.

On the other hand an exact elementary gap for the same T and same parity gives n2≥2 n1+log_2 T−O(1). In fact write d=(n2−n1)/2 positive integer and compare
   T[(2^d z1)^2−z2²]=3(2^(2d)−1)>0.
The difference 2^d z1−z2 is a positive integer, so the left side is at least T z2≥sqrt(T) 2^(n2/2). This proves the asserted gap after taking logarithms. Thus k2−k1≥n2/8−O(1).

Now return to the original fixed-for-T minimal 2-adic model of the color, with its integral formal group. The actual Q_i have exact formal parameter depth k_i+c_r for a fixed color constant c_r, and for these sufficiently deep points the 2-adic formal logarithm is isometric. Applying it to the torsion-free relation yields
   I log_2(Q3)=A log_2(Q1)+B log_2(Q2),
where log_2 here denotes the 2-adic elliptic formal logarithm (not a real base-two logarithm). The right-hand first term has valuation k1+c_r+v_2(A), with v_2(A)=O(log n2). This is strictly less than k2+c_r and hence than the valuation of the second term, by the linear gap just proved. It is also strictly less than the valuation of the left side, which is k3+c_r+v_2(I)≥k3+c_r. A nonarchimedean sum with a unique lower-valued term cannot have the higher valuation. Contradiction.

This combines the named complex elliptic-log theorem with the original literal dyadic square gap and formal local depth; neither alone supplies the global two-row bound. The result is still a per-kernel multiplicity theorem, not a bound on the number of distinct large prime or composite kernels, and no arbitrary squareowner is excluded by this section alone.


## 11. Fixed-rank generalization: complete independence of any fixed number of actual rows

For every fixed positive integer d there is a uniform cutoff n_0(d) such that any d+1 distinct actual exponents beyond it in the same color and with the same parity kernel T force rational quartic rank at least d+1. Equivalently a rank ≤d kernel admits at most d such sufficiently large actual rows in each color, globally across all heights. The cutoff may depend on d, but not on T or the heights of the rows. More generally any fixed number m of such rows are independent modulo torsion once their minimum exponent is sufficiently large depending on m.

Here is the extension of §10. If a set of at most d+1 actual vectors is dependent, take a minimal dependent subset of size m (necessarily m≥2). Sort n1<...<n_m, so that every proper subset of the Q_i is independent in the free rational vector space. A nonzero integral relation
   Σ_(i=1)^m A_i Q_i=τ
has every A_i nonzero and all coefficient sizes bounded by a fixed polynomial in 1+n_m (constants depending on d only). Indeed the first m−1 columns generate a rank-(m−1) lattice in its real span. Work with the saturation of that lattice inside the full rational free Mordell–Weil group. Its uniform shortest-vector lower height bound comes from the same fixed normalized elliptic curve and degree-two Northcott argument; Minkowski and determinant minors give integral relation coefficients O_d((1+n_m)^((m−1)/2)) up to fixed constants. As before τ=O since all Q_i are formal at2 and S is not.

Normalize over Q(sqrt T) to the fixed color curve, and let η_i be their small real logarithms. We have Σ A_i η_i=C_0 ω with |C_0| polynomially bounded in n_m, and |η_i|≪2^(-k_i) uniformly. For each j<m the partial linear form
   L_j=Σ_(i≤j) A_i η_i−C_0 ω=−Σ_(i>j) A_i η_i
is nonzero because the first j points are independent modulo torsion. Its modulus is at most O_d((1+n_m)^C 2^(-k_(j+1))). Apply the same primary David Théorème 2.1 as in §10, now to the first j elliptic logarithms and the fixed real period (allowed as a logarithm of the identity). All relevant heights are O(1+n_j); choose each log V_i=C_d(1+n_j), log B_David=C_d'(1+n_j+log(2+n_m)), and E=e. The allowed number of logs is at most d+1, and the field degree is fixed ≤2. The resulting crude power bound, compared to the displayed upper bound, gives
   n_(j+1) ≤ C_d (1+n_j+log(2+n_m))^C_d
for EVERY j<m. In particular, iterating at most d times (absorbing constants) yields
   n_m ≤ C_d' (1+n1+log(2+n_m))^K_d
for some finite fixed exponent K_d. For sufficiently large n_m the case n1≤log(2+n_m) is impossible, since n_m cannot be bounded by a fixed power of its logarithm. Otherwise the right side is at most C_d''(1+n1)^K_d. Thus n_m is polynomial in n1 and all the coefficients of the original relation have logarithmic size O_d(log(2+n1)).

Finally the exact literal square gap in §10 gives n2≥2 n1+log_2 T−O(1), so k2−k1 grows linearly in n1. The formal logarithms of all original Q_i at2 have exact depths k_i+c_r, with uniform fixed c_r, and are isometric for these sufficiently large rows. The first term A_1 log_2(Q1) in their relation has valuation k1+c_r+O_d(log n1), strictly below k2+c_r and hence strictly below the other nonzero terms. Their sum cannot vanish. Contradiction to minimal dependence. This proves the full fixed-rank global multiplicity result; no assertion about unbounded growing d, the distribution of T, or arbitrary squarefree infinitude is implied.


## 12. Quantitative growing-rank extension of the same independence argument

The fixed-d result can be made uniform for a slowly growing number of rows. There exists an absolute sufficiently small c_*>0 (depending only on the four fixed color curves) such that any m distinct actual rows of the same kernel and color are independent whenever their minimum n_* is sufficiently large and
   m ≤ c_* log n_*/loglog n_* .
The proof tracks the d=m−1 constants in §11 rather than using its fixed-d shorthand.

If dependent choose a minimal dependent subset of size m'≤m, let d=m'−1 and let n1 and n_m' be its minimum and maximum. The same saturated lattice argument gives
   log(2+max|A_i|+|C_0|) ≤ C d [log(2+n_m')+log(2d)].
Indeed in dimension d the shortest-vector lower bound is a fixed positive constant by bounded-degree Northcott; Minkowski's first theorem gives covolume lower ≥exp(−C d log(2d)) using the volume of a d-dimensional ball, and all d-minors of the height vectors have area ≤(C sqrt(1+n_m'))^d. The integer period coefficient has the same log bound from the sum of at most d+1 small logarithms.

For each nonzero partial complex sum in §11 put
   Y_j=2+n_j+C d [log(2+n_m')+log(2d)].
In David's explicit Théorème 2.1 with at most d+1 logs, degree ≤2 and E=e, its numerical constant has logarithm O(d² log(2d)) directly from the displayed formula C=2.9·10^6·10^(6k)·4^(2k²)·(k+1)^(2k²+9k+12.3), with k≤d+1. The fixed curve invariants and bounded log sizes give admissible log V_i=C(1+n_j) and log B=C Y_j. Its logarithm factors and product are bounded by Y_j^(2d+4) up to exp(O(d² log(2d))). Comparing with the exponentially small upper partial sum, and absorbing the fixed d log n_m' term in the definition of Y, yields
   Y_(j+1) ≤ exp(C d² log(2d)) Y_j^(2d+4).
Hence with K=(2d+4)^d, iteration gives
   log(2+n_m') ≤ K [C d² log(2d)+log(2+n1+C d log(2+n_m')+C d log(2d))].
All constants C here are absolute across the four color curves. Choose c_* small enough that whenever d≤c_* log n1/loglog n1, K≤n1^(1/10), for all large n1. Put x=log(2+n_m'). If x≥n1, the bracket is at most C d²log(2d)+log(C' d x), so the preceding inequality x≤K(B+log x) implies x≤O(K(B+log(2K)+1)) (substitute this threshold and use monotonicity of x−K log x beyond K). Here B=O(d²log(2d)), whence the latter upper bound is o(n1), contradiction. Thus x<n1; substituting into the same bracket immediately gives x≤n1^(1/3), say, for all sufficiently large n1. The relation coefficient logarithms are therefore O(d n1^(1/3)+d log d)=o(n1). Since n2−n1≫n1 by the exact dyadic gap, the first term in the local formal log relation has unique least valuation as before. Contradiction. This proves the claimed growing independent-row threshold. It does not assert a rank upper bound matching that rate for general actual T; for any fixed rank the earlier complete global multiplicity conclusion is unchanged.
