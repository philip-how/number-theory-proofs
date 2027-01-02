# Exact quartic isogeny Selmer matrices for every actual +3 composite kernel, Rédei 4-rank criterion for unconditional owner-image exclusion

2 January 2027, 09:30 pass. Extends the [earlier actual quartic theorem](plus3-quartic-rational-primitivity-prime-kernel-isogeny.md) (all-color rational primitive point and rank-one/rank-two owner-image exclusions) from prime kernels to arbitrary composite squarefree kernels, computing the exact two isogeny Selmer dimensions by a common transpose matrix. A concrete class-group criterion forces rank one unconditionally on a broad actual composite sector, so the earlier weighted quartic-image isolated-owner exclusion no longer needs an abstract rank assumption there. No claim that arbitrary actual kernels satisfy the criterion, nor arbitrary owner exclusion.

## 1. Actual fields and matrix notation

Take an actual row N=2^n+3=Tz², n=4k+r, 0≤r≤3, D=2^r,a=2^k, T positive squarefree, sufficiently large k. By the earlier quartic construction the rational curve
   E:y²=x³−B T² x,    B=12,24,3,6 for r=0,1,2,3 respectively,
has a non-torsion rational point Q, fully primitive modulo its eventual torsion C2. Its companion 2-isogenous curve is E′:y²=x³+4B T² x. Both are the minimal models from the prior note at all odd primes and at2 (minimality is unnecessary for the isogeny equations below). T,z are odd and coprime3, T≡3 mod8, and T≡1 mod3 if n even, 2 if n odd.

For every prime q|T, the literal relation D a⁴≡−3 modq gives (−B/q)=1. It also gives, for q≡1 mod4, the quartic characters
   (B/q)_4=(−4B/q)_4=(D/q).                             (1)
Indeed −3/D is a fourth power modulo q, so (−3D/q)_4=(D/q). Since B/(3D)=4 or1/4, the remaining factor in (B/q)_4 is (−1/q)_4·(2/q)=1 for q≡1 mod4, and the additional factor in −4B is the same. Thus (1) is exact for the ACTUAL kernel, not an assumed arbitrary residue profile.

Split the prime factors of T into p_1,...,p_l ≡1 mod4 (the plus primes) and q_1,...,q_b ≡3 mod4 (minus primes), with b odd, since T≡3 mod4. In this note l replaces the dyadic a in all matrix dimensions. Let [x/p] in F_2 denote the quadratic bit: its character is (−1)^[x/p]. Define A an l×l symmetric binary matrix and C an l×b binary matrix:
   A_ij=[p_j/p_i] for i≠j,
   A_ii=[D/p_i]+Σ_(s|T prime, s≠p_i)[s/p_i],
   C_ij=[q_j/p_i].
For parity even put A_*=A,C_*=C; parity odd put u_+=([2/p_i]) and u_−=([2/q_j]) as column vectors, and
   A_*=A+u_+ u_+^T,     C_*=C+u_+ u_−^T.
Let R be the rank of the column matrix H=[A_*; C_*^T], equivalently of its transpose [A_* C_*]. In odd color r=3 set v=[u_+; 1_b+u_−] and let R_3=rank(H|v).

**Exact isogeny Selmer theorem:** write S,S′ for the two standard 2-isogeny Selmer groups parametrized by the x-coordinate squareclasses for E,E′ respectively (the group convention transposes which isogeny name is used; these definitions specify the groups). Then
   r=0,1,2:   dim S=1+l−R,   dim S′=1+l+b−R;
   r=3:       dim S=2+l−R_3, dim S′=1+l+b−R_3.          (2)
Consequently the rational Mordell–Weil rank obeys
   r=0,1,2:   rank E(Q) ≤ b+2(l−R);
   r=3:       rank E(Q) ≤ b+1+2(l−R_3).                (3)
These formulas include exact local groups, not just upper bounds for their dimensions. Equation (3) is an upper bound because global rational images may have nonzero isogeny Selmer defects.

## 2. Isogeny descent and the exact conditions at q|T

For a curve y²=x³+B_0x the standard 2-isogeny squareclass Selmer group is represented by squarefree signed divisors d of B_0 for which the homogeneous space
   V²=d U⁴+(B_0/d) W⁴                                (4)
has a nontrivial point over every completion (U,W locally integral with at least one a unit, using homogeneous scaling). The torsion class B_0 always belongs; we may choose a representative modulo that class within a pair. The rational images α(E),α(E′) are subgroups, and 2^rank=|α(E)||α(E′)|/4 as used in the audited prime-kernel theorem.

For an actual odd prime s|T, the coefficient B_0 has valuation2. If s divides d, both coefficients in (4) have valuation1, so both U,W must be units and the ratio −(B_0/d²) after cancelling s² must be a fourth power modulo s. This condition is also sufficient: lift its unit fourth root by Hensel (s≠2), choose V=0 locally. If s∤d, either U is a unit, requiring (d/s)=1, or s|U and W is a unit, requiring (B_0/(s²d)/s)=1 after dividing by s². These are sufficient by choosing W=0 or U=0 respectively and taking the local square root.

For E the first condition excludes selection of any minus prime, since (B/q_j)=−1. At every unselected prime it reduces to (d/s)=1 because (−B/s)=1. At a selected plus prime condition (1) reduces the fourth-power test to (D T/d /p_i)=1. Write the candidate d=d_0 Π p_i^{x_i}, where d_0 uses only −1,2,3, and x∈F2^l. Thus its exact actual-prime tests are
   A x = β_+(d_0),      C^T x=β_−(d_0),                (5)
where β_+,β_− list the corresponding quadratic bits of d_0. The matrix diagonal in §1 follows by combining the unselected row Σ_{j≠i} x_j[p_j/p_i]+[d_0/p_i]=0 with the selected row adding [D/p_i]+Σ_{s≠p_i}[s/p_i]. Reciprocity with a plus prime makes the minus-to-plus coefficient C^T exactly.

For E′ every minus-prime test is vacuous: an unselected prime has either d or B_0/(s² d) square because the coefficient unit character is −1; a selected minus prime passes because fourth powers are squares in a residue field with q≡3 mod4 and (−4B/q)=1. At plus primes the conditions are identical to E by (1), now allowing any selected minus primes. Thus with d=d_0 Π p_i^{x_i} Π q_j^{y_j},
   A x+C y=β_+(d_0).                                   (6)
All these are lower as well as upper local conditions, not merely necessary tests.

## 3. Complete local tests at 2,3, infinity and all other primes

At infinity on E either sign of d is permitted because the coefficients have opposite sign; on E′ necessarily d>0 and then the real place is soluble. At a prime outside 2,3,T both coefficients are units; the smooth genus-one quartic reduction has an F_p-point by the Hasse bound (p≥5), and Hensel lifts a smooth point of its proper model. Thus only 2 and3 remain.

### Even colors r=0,2

All primes dividing T are 1 mod3, because (−3/s)=1. A product X of selected plus primes is 1 mod4 and 1 mod3. For E, the candidates are exactly d_0∈{1,−3} modulo the restrictions at2 (the two choices differ by the torsion class −3 of B_0). To verify, if B_0=−3T² only odd d possible. For d_0=−1 or3 both quartic coefficients are 3 mod4, impossible with one U,W odd. If B_0=−12T² and odd d with d_0=−1 or3, then d≡3 mod4; U odd makes RHS 3 mod4, and U even,W odd makes the divided-by-4 RHS 3 mod4. Both impossible. For even d=2d_1 with d_1 odd, both coefficients have valuation1 and both U,W must be odd. Since T²≡9 mod16, the divided-by-2 RHS ≡d_1−27/d_1 mod16, which is 6 or10 mod16 as d_1 ranges over odd units. Thus the RHS modulo32 is 12 or20, neither square. No even d. Conversely choose d_0=1 as representative: if d≡1 mod8 choose W=0, if d≡5 choose U=0 since the other coefficient has even valuation and odd part squareclass −3/d≡1 mod8. Thus local2 soluble. At3 d≡1 mod3 is square, so local3 soluble. The other representative follows by torsion multiplication. Both choices have β_+=β_−=0 in (5).

For E′ the candidates are d_0∈{1,3}, again one free torsion bit. If B_0=12T² and d=2d_1 even, forcing U,W odd gives RHS/2≡4d_1≡4 mod8, i.e. RHS ≡8 mod16, impossible. If B_0=48T², even d gives coefficient valuations1 and3; if U odd minimum valuation1, while if U even,W odd minimum3, impossible. Thus d odd. All odd units d are soluble at2 as follows. For B_0=12T², if d≡1 or5 mod8 choose U odd, W even or odd respectively to obtain odd square RHS (other coefficient 4 mod8). For d≡3 or7, choose U even and W odd; divide by4, making RHS ≡3/d+4ε mod8, where ε=0 if U divisible4 and1 if U exactly twice odd. Choose ε so this is1 mod8. For B_0=48T², if d≡1 choose W=0, and if d≡3 choose U=0; the other coefficient's odd part 3/d is then square. For d≡5 or7 choose U=2s,W odd with s odd. Divide RHS by16 to obtain d s⁴+(3T²/d)W⁴. This is 4 mod16 since T²≡9 mod16 and d≡5 or7 mod8. Odd fourth powers modulo32 are 1 or17, so varying s or W makes it 4 mod32; dividing further by4 gives an odd 1 mod8 square. Thus these are genuine local points. At3 take the torsion representative d_0=1, where any selected product is1 mod3, giving solubility. At q+ the β of both torsion choices is zero because (3/p_i)=1. Consequently (5),(6) are exactly Hx=0, H^T(x,y)=0 in these even colors; include the one free torsion bit each for the first line of (2).

### Odd colors r=1,3

All prime factors of T satisfy (−6/s)=1, hence residues 1,5,7,11 mod24. At plus primes [3/p_i]=[2/p_i]=u_{+,i}; at minus primes [3/q_j]=1+[2/q_j]=1+u_{−,j}. At every actual prime [−3/s]=[2/s]. The mod8 bits of an odd selected product Z are t=[2/Z] and s=[−1/Z], so Z≡(−1)^s 5^t mod8. Also Z≡(−1)^t mod3 by the listed residues. For E only plus primes are selected, so s=0, t=u_+^T x.

On E in r=1 (B_0=−24T²), choose the odd representative modulo torsion class −6. Then U must be odd (otherwise W odd gives valuation3), and the mod8 test requires d≡1. Exactly one odd d_0 works for each t: d_0=(−3)^t. Thus β(d_0)=t u on all primes, with u=[u_+;u_−]. This is equivalent to Hx=0 for the modified matrix A_*,C_* in §1. At2 d≡1 supplies a square by W=0. At3 if t=0, d is 1 mod3; if t=1 the coefficient d has factor3 and the other coefficient has unit part 8/X≡1 mod3, so choose U=0. Hence the exact local group has one free torsion bit and the indicated kernel dimension.

On E in r=3 (B_0=−6T²), again choose the odd representative. U must be odd; then RHS mod8 is d or3d depending on W even or odd. Thus d≡1 or3, giving exactly two odd d_0 choices d_0=(−3)^t 3^j (as squareclasses), j∈F2. Their β vector is t u+j[u_+;1_b+u_−]. The local2 necessity is sufficient by choosing W parity to produce odd 1 mod8 RHS. At3 check four representatives: t=0,j=0 gives d=X≡1; t=0,j=1 gives odd part of other coefficient −2/X≡1; t=1,j=0 gives 2/X≡1; t=1,j=1 gives d squareclass −X≡1. Thus all local3 soluble. The exact equations become Hx+j v=0 and the free variables are x,j and the single torsion bit, proving dim S in r=3.

On E′ choose the odd representative modulo torsion class6, so d_0=1 or3. For selected plus/minus products use t=u_+^Tx+u_−^Ty and s=Σ y_j. In r=1 (B_0=96T²), if U odd then mod8 requires d≡1. If U even,W odd, U must have valuation1 (otherwise unique odd min5); dividing by16 gives odd RHS ≡d+6/d=7d mod8 requiring d≡7. Both tests are sufficient by the chosen primitive U,W and odd-square criterion. Thus d≡1 or7, which forces precisely d_0=3^t with no restriction on s. At3 t=0 gives d≡1; t=1 gives other coefficient unit part 32/Z≡1. The plus-prime equations become A_* x+C_* y=0, completing (2) in r=1.

In r=3 (B_0=24T²), U must be odd (otherwise unique odd min3), and d≡1 mod8 exactly. Hence d_0=3^t and s=t. This latter equation is v^T(x,y)=0. At2 sufficiency is by d square, and at3 by d≡1 or other coefficient's unit part 8/Z≡1 according to t. Thus the exact dual matrix is (H|v)^T, and inclusion of its free torsion bit proves (2) in r=3. This completes all local conditions without invoking a rank parity conjecture.

## 4. Connection to Rédei 4-rank of imaginary quadratic class groups

Use the standard Rédei matrix in transpose convention: row i, column j (i≠j) is [s_j^*/s_i] for signed prime discriminants s_j^*, with diagonal chosen for each row to sum to zero. Peter Stevenhagen, [Rédei reciprocity, governing fields and negative Pell](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/128E98F4B96AB15B77CDF63E6E27D447/S0305004121000335a.pdf/redei-reciprocity-governing-fields-and-negative-pell.pdf), Theorem 3.1 and equation (16), checked in the primary text, gives 4-rank r_4=#prime discriminants−1−rank(full matrix), and explicitly describes the transpose convention and diagonal via column sum in his convention. Imaginary quadratic fields have narrow=ordinary class group. For imaginary discriminants the all-one vector is also the relation among ambiguous ideals, so the full kernel has dimension r_4+1 and includes the all-one.

In even colors take K=Q(sqrt(−T)), discriminant −T. Its full signed prime-discriminant product is Π p_i Π(−q_j)=−T since b odd. Restrict the transposed Rédei matrix to columns attached to plus primes and all rows. Offdiagonal entries are precisely the Legendre bits in A,C, since a plus denominator sees −1 as a square and a plus numerator is unchanged. Its diagonal in plus rows is Σ_{s≠p_i}[s/p_i], identical to A_ii because D is a square in even colors. Thus H is precisely that column restriction.

In odd colors take K=Q(sqrt(−2T)), discriminant −8T, with additional prime discriminant +8 multiplying the product −T. Let R_0 be the transposed Rédei matrix for −T and u=[u_+;u_−]. The full transposed Rédei matrix for −8T, putting the prime2 last, is
   [ R_0+diag(u)    u
           u^T      1 ].
The odd offdiagonal entries are unchanged; the extra column entries are [8/s]=[2/s]; the extra row entries are [s^*/2]=[2/s] by Kronecker; its diagonal is Σ_s [2/s]=[2/T]=1. Eliminating the bottom row and column (pivot1) gives Schur complement R_0+diag(u)+u u^T, with full rank equal to one plus that complement's rank. Its kernel has dimension r_4(K)+1 and contains the all-one vector on odd primes (row sums zero since u^T1=1). Restrict its columns to plus primes: this is exactly H, by the literal [D/p_i]=u_{+,i} and the modifications in §1.

In BOTH parities, the kernel of H identifies with the corresponding full projected Rédei kernel vectors whose coordinates on the b minus primes are all zero. Their dimension l−R is at most r_4(K), because the full kernel has dimension r_4+1 and its all-one is not in the restricted subspace. If b=1, the dimension equals r_4(K): subtract the full all-one from any full kernel vector to zero its unique minus coordinate, giving a direct complementary copy. Thus (3) gives
   r=0,1,2:   rank E(Q) ≤ b+2 r_4(K);
   r=3:       rank E(Q) ≤ b+1+2 r_4(K)                 (7)
using R_3≥R in the last inequality. In particular if b=1 and r_4(K)=0, the exact rational rank is 1 at r=0,1,2 by the actual non-torsion point. All isogeny Selmer upper sets in (2) are then attained by rational images from the rank formula, so both isogeny Sha defect groups vanish and Sha(E)[2∞]=0. In r=3 the upper bound is 2 (no unconditional exact rank asserted).

## 5. Consequences for actual repeated owners and limitations

The broad COMPOSITE kernel condition b=1 and Cl(Q(sqrt(−T))) 4-rank0 for even colors, or Cl(Q(sqrt(−2T))) 4-rank0 for odd r=1, forces the full rank-one primitive generator theorem, with no bound on T or the size of the erased part. Therefore all weighted actual cofactor-image exclusions and exact local inherited depths of §§6–8 of the [earlier quartic proof](plus3-quartic-rational-primitivity-prime-kernel-isogeny.md) apply WITHOUT an abstract rank hypothesis on this explicit class-group sector. In particular any actual such T which itself equals a positive weighted quartic image T=L u⁴+M v⁴, gcd(L,T)=1, LM/(3D) a rational fourth power, necessarily has z=1; every isolated actual erased prime, however large, is ruled out in that sector. All alternate representations T w² in that menu obey z|w and the exact earlier owner-depth formula. Rank-bounded actual kernel multiplicity also follows from the earlier global fixed-d result under these computed rank upper bounds.

For general composite T, (2) is an exact isogeny Selmer computation, but does not equate its capacity with proven rational rank absent the rank-one lower-upper squeeze. In particular no automatic finiteness of Sha or rank parity inference is asserted. Nothing shows that all actual T have b=1, small class 4-rank or a second weighted quartic representation. Arbitrary intermediate isolated squareowners are therefore still unresolved.

## 6. Dominant-minus-prime composite rank-two owner exclusion and a general coset packing consequence

The rank-two cofactor exclusion of the 09:00 note §9 extends to composite kernels here. Suppose r=3 and the computed dimensions are dim S=dim S′=2, so (3) gives rank ≤2. This holds if b=1 and R_3=l, which follows if b=1 and r_4(Q(sqrt(−2T)))=0. Let q_- be the largest prime factor of T with q_-≡3 mod4 (the unique one in the stated sufficient sector). If T itself is an admissible weighted quartic image T=L u⁴+M v⁴, with gcd(L,T)=1 and LM/(3D) a positive rational fourth power, then
   z=1   or   z≥c q_-²/T                                 (8)
for a fixed c>0 independent of T. Thus the condition 1<z<c q_-²/T excludes every actual erased owner in this composite sector; it is nontrivial when the minus prime dominates the entire parity kernel. More generally any admissible alternative L u⁴+M v⁴=T w² satisfies z w≥c q_-²/T unless its rational quartic point equals ±Q, in which case the earlier exact owner transfer gives z|w.

Indeed any non-torsion rational R has v_{q_-}(x(R))≠1. Otherwise x=q_-·unit gives RHS of its curve valuation3 because (B/q_-)=-1 and the normalized unit cannot square to B times (T/q_-)². As T squarefree, x(R)/T has nonzero q_--valuation, so hhat(R)≥(1/2)log q_-−O(1) by fixed-curve comparison. In rank one use the complete transfer from the previous note. In rank two, the upper capacity exactly2 is attained and both Selmer images must attain the dimensions in (2); for the specified r=3 condition dim S=2 and dim S′=2. Thus α(E) has order4 and the kernel of E(Q)/2E(Q)→α(E) has order2. Both actual Q and any admissible quartic alternate Q′ (including moving coefficients under the earlier gcd and product conditions) have positive rational-square x and are not 2-divisible modulo torsion by the anti-invariant argument. They therefore determine the same nonzero kernel class. Their rational halves (Q±Q′)/2 exist. If neither is torsion, choose the smaller canonical-height one by the parallelogram law, giving
   (1/2)log q_-−O(1) ≤ (hhat(Q)+hhat(Q′))/4
      ≤ (log(T z²)+log(T w²))/8+O(1).
The uniform upper on hhat(Q′) follows from the weighted normalization and AM–GM in the earlier §9, without bounds on L,M. Thus z w≥c q_-²/T. If one half is torsion, both Q,Q′ lie in the positive real identity component and hence Q′=±Q (the only nontrivial eventual rational torsion S is on the other component). The earlier exact formal owner transfer with m=±1 gives z|w because both points' torsion translates are ± equal. Taking w=1 proves (8).

The same height-floor argument gives a general packing statement with NO rank upper of two. Put s′=dim S′ from (2). The kernel of α(E):E(Q)/2E(Q)→α(E) has order |α(E′)|/2≤2^(s′−1), by the isogeny rank formula and eventual torsion C2. All admissible quartic representation points lie in this kernel, are nonzero there by their 2-indivisibility, and lie in the same real identity component. If two such representations have distinct points modulo sign but the same kernel class, the half-sum/half-difference argument proves w_1 w_2≥c q_-²/T. Consequently among admissible representations of T itself (w=1), provided q_-²/T>C for a sufficiently large fixed C, at most 2^(s′−1)−1 distinct points modulo sign can occur; distinct means distinct rational points up to negation, not different coefficient parametrizations of the same point. If that many DO occur, their classes exhaust the maximal possible nonzero kernel cosets. The actual dyadic point must then share a class with one of them. Hence any actual row with 1<z<c q_-²/T is impossible in this exhaustion sector as well. This is only a conditional cofactor-profile statement on the existence of the stated representation menu, not an unconditional density theorem. It extends the arithmetic mechanism to larger actual rank without presuming that first isogeny descent bounds the rank by two.