# Exact continued-fraction midpoint encodes the literal factorial square erasure

10:00 pass, 2 January 2027. Elementary identity for actual factorial Pell fields, on rows where the canonical norm-one factorial unit is fundamental; no generic squareowner rarity. New exact midpoint extraction rather than merely a large-regulator condition.

Fix c>0, sign s=±1, n large, F=n!/c integer. Write F=D A², F+s=T z² with D,T positive squarefree, A,z positive. Then gcd(F,F+s)=1; A is even for large n, z is odd and all its prime factors exceed n. D>1 and A>1; assume T>1. In the actual real quadratic E=Q(sqrt(DT)) put M=DT squarefree. The canonical positive norm-one unit is
    X+Y sqrt(M)=2F+s+2Az sqrt(M),  X=2F+s, Y=2Az.
It has no norm-minus-one unit: its positive square root A sqrt D+z sqrt T lies outside E (D,T independent squareclasses), while a norm-minus-one generator would make every totally positive norm-one unit a square in E. Assume the canonical unit itself is the fundamental norm-one unit in E; the previously audited fixed signed-shift primitive proof supplies this on all but O_c(Xscale^(33/34)) rows in dyadic n∈[Xscale,2Xscale], independently of actual owner height. One may equally use the stronger prior primitivity result wherever its hypotheses apply. Since the canonical unit has integer Pell coordinates, it is also the fundamental norm-one solution in the integer order Z[sqrt M]. We reserve X,Y for its Pell coordinates, not the dyadic scale.

Let the ordinary simple continued fraction of sqrt M have period
    sqrt M=[a0; overline(a1,...,a_(2k−1),2a0)]
of even length 2k (norm−1 Pell equation is insoluble). It is palindromic in the first 2k−1 digits. Write b=a_k and
    N=M(a1)...M(a_(k−1))=[[u,v],[w,t]], M(a)=[[a,1],[1,0]],
with the empty product I if k=1. Then det N=u t−v w=δ=(-1)^(k−1). The convergent [a0;a1,...,a_(2k−1)] equals X/Y by the standard Pell continued fraction theorem.

## 1. Exact factorization of the palindrome

The palindromic product of the digit matrices before the final 2a0 is N M(b) N^T. Its entries are
    P=u(bu+2v), Q=buw+vw+ut, R=bw²+2wt.
Multiplication by M(a0) gives Y=P and X=a0P+Q. Since Q−δ=w(bu+2v) and Q+δ=u(bw+2t), this is the exact pair
    X−δ=(a0 u+w)(bu+2v),
    X+δ=u[a0(bu+2v)+bw+2t].                         (1)
The prefix has gcd(u,w)=1, so (with no factor 2 loss!)
    gcd(Y,X−δ)=bu+2v.                              (2)
On the other hand the literal factorization gives
    gcd(Y,X−s)=gcd(2Az,2D A²)=2A,
    gcd(Y,X+s)=gcd(2Az,2T z²)=2z,                  (3)
using gcd(F,F+s)=1. Combining (2) and (3) yields exactly
    δ=s:   u=z,   bu+2v=2A,   a0 z+w=D A;
    δ=−s:  u=A,   bu+2v=2z,   a0 A+w=T z.          (4)
Thus the actual FULL square part z of the normalized shifted factorial, including every exterior owner power in it, is encoded by one of the two exact half-period continuants. No odd-prime-only approximation, conductor uncertainty or omitted factor is used.

In a nonempty prefix u≥1, 0<v≤u and 0<w≤u; both inequalities are strict if u>1. This follows either from the explicit convergent matrix or induction, with equality only possible at a single digit 1 and u=1. For the empty prefix v=w=0 and u=1. The middle digit is positive, hence bu+2v≥u. Therefore:
* If z<A/2, then δ=s necessarily (the alternative requires 2z≥A).
* If z>2A, then δ=−s necessarily (the first alternative requires 2A≥z).
In particular when the actual square erasure has polynomial height, z≪A because log A=(1/2+o(1))n log n (for example D≤prod_(q≤n)q has log O(n), while logF∼nlogn). In that sector the half-period parity is fixed: k odd for s=+1, k even for s=−1.

If k=1 then δ=+1 and u=1. For s=+1, (4) forces z=1, i.e. no exterior repeated factor at all. Conversely if z=1, positive sign and canonical fundamental, then δ=s and u=1; any nonempty prefix with u=1 must have exactly one digit equal to1 (all longer prefixes have numerator≥2), which would give δ=−1. Thus k=1 exactly. For s=−1, k=1 would require u=A=1, impossible for large n. Consequently in the positive shift case, PERIOD TWO is equivalent to squarefreeness of the normalized F+1 on the canonical fundamental nonsquare rows. Every actual squareowner forces period at least four in positive sign, and if z<A/2 then it forces period at least SIX (k odd and k≠1). In negative sign period two is impossible irrespective of owner. These are actual arithmetic restrictions, not a claim that period four or six is rare.

## 2. Exact middle digit and Euclidean algorithm reconstruction in the small-erasure branch

Suppose z<A/2 and z>1; this includes any actual even-depth owner whose FULL normalized square erasure z is of polynomial height (the height of a single owner alone does not bound z). Then δ=s, u=z. From (4), 2A=b z+2v with z odd, so b is even. Since 0<v<z and gcd(A,z)=1,
    b=2 floor(A/z),  v=A mod z,  a0=floor(D A/z),  w=D A mod z,  t=(s+v w)/z.          (5)
The equality for a0 follows from a0 z+w=D A and 0<w<z. The expression for t follows from det N=s. All residues in (5) are the least positive ones. The integrality of t is consistent with the actual row congruence F=D A²≡−s mod z. The palindromic CF prefix is determined by these rational continuants: the reversed digit list a_(k−1),...,a1 is the positive simple continued fraction of u/v=z/(A mod z), with its terminal convention fixed by determinant parity s. A rational >1 has its canonical positive-digit representation with terminal digit ≥2 and exactly one alternative obtained by replacing the last digit d≥2 by (d−1,1); these have opposite length parity. Thus the full period is recovered by a Euclidean algorithm on the literal square erasure and one residue modulo it, plus the explicit central and final digits. In particular its length is O(log(2z)) uniformly, independently of the gigantic ordinary size of F. This is sharper than a generic O(log M) or worst-case regulator-based length bound when z is small.

Example: in positive sign, the first possible period SIX (k=3) has prefix M(a1)M(a2), hence z=a1 a2+1, v=a1, w=a2. It is equivalent to the exact least-positive-residue equation
    (A mod z) (D A mod z)=z−1,                    (6)
among this small-erasure canonical branch, because t=1 if and only if the prefix determinant+1 represents two digits: from v,w≥1 and u=vw+1, the matrix is exactly M(v)M(w) and the rational representation has even length 2. The generic congruence only requires that product to be −1 modulo z, so (6) is a stricter necessary and sufficient arithmetic condition for this very short period. It is not claimed that the short period case has zero density among actual squareowners.

## Scope

The identity is exact and useful as an alternate encoding of unknown literal square erasures by ordinary continued-fraction periods. It gives a direct deterministic period-two criterion for positive normalized shifts, fixed midpoint parity in the small/large erasure sectors, and a quantitative period bound and full Euclidean description when the square erasure is small compared with A. It is not an algorithm for revealing the erasure without factoring M (which itself contains the unknown cofactor squareclass), and no distribution estimate for the periods of these actual fields is presently available. The arbitrary isolated squareowner remains unresolved.

## 3. Exact all-height Euclidean symmetry, sharper parity and period exclusions

Let A,z be as above. In the alternative branch δ=−s, equation (4) gives u=A and w=T z−a0 A. Since A>1, the prefix inequalities give 0<v,w<A, and determinant δ gives v w≡−δ=s mod A. The original equation T z²=D A²+s gives T z²≡s mod A. As gcd(Tz,A)=1, cancellation yields v≡z mod A, so v is exactly the least positive residue z mod A. Then 2z=b A+2v shows b=2 floor(z/A), in particular it is even. We obtain the symmetric explicit formulas
    δ=−s: u=A, v=z mod A, w=T z mod A,
           b=2 floor(z/A), a0=floor(T z/A), t=(−s+v w)/A.             (7)
For δ=s, the formulas (5) already imply A>=z, since b is a positive even digit, as long as z>1. If z=1 we have k=1 in positive sign; in negative sign the same formulas give u=1 and possible k=2 prefix (a1=1), a special case outside the actual-owner branch. For actual z>1, equations (5) and (7), and gcd(A,z)=1, show EXACTLY
    z<A  iff δ=s,
    z>A  iff δ=−s.                                                   (8)
There is no intermediate factor-two ambiguity. In either case the half-prefix numerator is min(A,z), its upper-right entry is max(A,z) mod min(A,z), and the central digit is twice the first Euclidean quotient of the larger by the smaller. In particular the entire sequence a1,...,a_(k−1), up to reversal, is the continued fraction of min(A,z)/(max(A,z) mod min(A,z)), with the terminal convention determined by (8). The whole half-period length is governed by the Euclidean algorithm on the two actual square parts A and z. This gives period length O(log min(A,z)) for actual z>1, uniformly at all heights. It also gives the exact parity of k from the comparison A vs z. Since T z²=D A²+s and A,z>1, z>A is equivalent to T<D (D,T are coprime and >1, so unequal); z<A equivalent to T>D. Indeed if T>D, then T A²>D A²+s, and similarly if T<D then T A²<D A²+s.

For all large n, log D=O(n), using D supported on primes≤n, whereas log A=(1/2+o(1))n log n. Thus A exceeds every fixed power of D, not just D itself. This makes the short periods in the LARGE-erasure branch very restrictive.

**Positive period four is impossible at all heights.** If s=+1 and k=2, then δ=−1=−s, hence z>A and u=A. The one-digit prefix has v=w=1. Equation (7) gives z≡1 and T z≡1 mod A, so T≡1 mod A. But z>A implies 1<T<D<A for large n, contradiction. Combined with the existing period-two equivalence, every actual repeated exterior factor on the canonical positive sign branch forces period at least SIX, with no bound on the size of the full square erasure. If z>A then k is even, so it forces at least EIGHT; on that branch the regulator estimate below is stronger.

**Negative period six is impossible.** If s=−1 and k=3, then δ=+1=−s, hence z>A and 1<T<D. The two-digit prefix has u=A=v w+1, v,w≥1, w≡T v mod A. Write T v=w+m A with m>=0 (the least-positive-remainder convention). If m>=1 then
    v(T−m w)=w+m.
Thus m w<T, and in particular m,w<T. It follows that v=(A−1)/w>(A−1)/T>2T for large n, whereas v<=w+m<2T by the positive integer T−mw; contradiction. Hence m=0, w=T v, and A=T v²+1.

Moreover T|D−1 because T|A−1 and T|(D A²−1). Write D=1+T d with integer d>=1, and z=j A+v (j=floor(z/A)>=1 from (7)). Substituting the exact Pell-type equation T z²=D A²−1 and A−1=T v² gives
    z²=d A²+v²(A+1),
    (j²−d) A=v(v−2j).
Since gcd(A,v)=1, A divides v−2j. But v^2=(A−1)/T < A, and j<z/A<sqrt(D/T)≤sqrt D; both v and 2j are <A for large n, so |v−2j|<A. Thus v=2j and d=j². Consequently A=1+4Tj²=4D−3, contradicting A≫D. This excludes negative period six at all heights: the required parity already forced the large erasure branch. In negative sign period four, the one-digit branch has δ=s, u=z, v=w=1, so A≡D A≡1 mod z. Thus z divides gcd(A−1,D−1), in particular z≤D−1. This is an explicit necessary height restriction on the actual full square erasure in that period-four branch.

Finally in either sign, whenever z>A (equivalently T<D), M=DT<D². The canonical Pell coordinates satisfy Y=2Az>=2A². Every continued fraction digit of sqrt M is ≤2 a0≤2D. The convergent denominator Y of length 2k digits (excluding a0 but including 2k−1 subsequent digits) is at most (2D+1)^(2k−1) by the continuant recurrence. Hence
    2k−1 >= log(2A²)/log(2D+1) ≫ log n.
This elementary regulator/continuant estimate explains why no *fixed* period is possible on the large-erasure branch for sufficiently large n; the explicit short-period identities above additionally give exact finite arithmetic obstructions and the all-height lower bound six in positive sign. No distribution estimate for the small-erasure CF lengths, or mechanism forcing period two at any n, has been established.

## 4. Removing the primitivity hypothesis from the canonical length, and elementary full primitivity in the small-erasure sector

The midpoint identity need not discard any rows merely because the canonical unit is not fundamental. Let eta be the positive fundamental integer-order Pell unit and write beta=X+Y sqrt M=eta^j. The exponent j is necessarily odd, because beta is not a square in E; this was shown solely from independent squareclasses D,T. If the minimal simple CF period of sqrt M is ell (even), the solution eta^j is the convergent after j full periods minus the last digit, by the standard Pell theorem. Define the **canonical length** ell*=j ell. The first ell*−1 digits are palindromic: the original period word has reversal symmetry after removing its final 2a0, and repetition preserves this symmetry with the separating 2a0 digits. Thus §§1–3 apply verbatim with 2k=ell*, without any primitivity input or exceptional set. In particular the positive canonical length is two if and only if z=1, and any actual repeated factor forces canonical length ≥6. This is a statement about the minimal period itself only when j=1. The exact reconstruction of ell* from the Euclidean algorithm on A,z holds on every row with T>1, D>1, z>1.

In fact on every sufficiently large row in the substantial sector z=o(F^(1/3)), beta is the fundamental norm-one unit even in the full ring of integers. Here is an elementary proof not invoking any prime-valuation asymptotic or factorial-polynomial-point theorem. Write beta=epsilon^m with epsilon>1 the fundamental positive norm-one generator of the full ring. There is no norm−1 unit by the preceding square-root argument, and beta nonsquare makes m odd. If m>1 then m>=3. Put x=epsilon+epsilon^(-1), an integer >=3. The odd trace identity, with P_m the monic trace polynomial and R_m its standard odd half-power factor, is
    4(F+s)=P_m(x)+2s=(x+2s) R_m(−s x)^2.
For clarity, the absolute values of the two trace factors at epsilon>1 are
    |R_m(x)|=(epsilon^(m/2)−epsilon^(−m/2))/(epsilon^(1/2)−epsilon^(−1/2)),
    |R_m(−x)|=(epsilon^(m/2)+epsilon^(−m/2))/(epsilon^(1/2)+epsilon^(−1/2)).
They follow by summing the symmetric geometric progression for odd m; the second sign alternates in the polynomial but its absolute value is as displayed. Both are at least (1/2)epsilon^((m−1)/2), uniformly for x>=3 and odd m>=3 (the first ratio is even ≥epsilon^((m−1)/2)). Since x+2s is a positive integer whose squarefree kernel is T, this equality implies 2z≥|R_m(−s x)|. Therefore
    z≥(1/4) epsilon^((m−1)/2)=(1/4) beta^((m−1)/(2m))
      ≥(1/4) beta^(1/3) ≫ F^(1/3).
This contradicts z=o(F^(1/3)). The same proof supplies a fixed small absolute threshold c0 F^(1/3) below which m=1, since beta=2F+s+2sqrt(F(F+s))∼4F. Thus every small-erasure row (including polynomial-height full erasure, as opposed to just one polynomial owner) has the exact CF period assertions unconditionally without the named preprints. In very large erasure sectors one may use the already audited stronger full primitivity theorem or retain the unconditional canonical-length formulation. This is still not a rarity or fixed-shift squarefree-infinitude claim.

## 5. A stronger actual repeated-owner gap in the period-four negative profile

For the negative sign, z=1 (normalized squarefree value, not exact square) implies canonical length four: δ=s=−1, u=1, and the prefix is the single digit 1, with b=2A−2 and a0=D A−1. For actual z>1, canonical length four instead gives the exact congruences A≡D≡1 mod z from §3. These enable a genuine strengthened same-owner transfer across two physical factorial rows. It does not address isolated owners.

Let n<m be two sufficiently large rows for the SAME fixed nonzero signed shift (same fixed normalization c), with F_i=i!/c, F_i=D_i A_i² as usual. Suppose a common exterior prime p>m has p^(2e)|F_i+s and p^e|z_i for both rows, e>=1, and the extra residue profile holds:
    A_n≡A_m mod p^e,     D_n≡D_m mod p^e.            (9)
All these residues are units, since p>m. This profile is automatic for two actual negative canonical-length-four squareowner rows (both pairs of residues equal 1). More generally no CF assumption is needed if (9) is provided.

Write D_n=g d, D_m=g f with g=gcd(D_n,D_m), so d,f coprime squarefree. The integer ratio R=A_m/A_n exists because each factorial valuation after subtracting the fixed c-valuation is nondecreasing and the squarepart takes the floor of half of it. The exact factorial transfer product is
    K=m!/n!=R² f/d.
Since K is integral and gcd(d,f)=1, d|R²; squarefreeness of d gives d|R. Hence with S=R f/d a positive integer,
    K=R S,   R≡S≡1 mod q, q=p^e,                    (10)
by (9), and p^(2e)=q² divides K−1 because both normalized factorial values are −s modulo q². If m−n>=4 then K is divisible by4, so neither R nor S can be 1: R=1 forces d=1 and K=f squarefree; S=1 forces f=1 and R=d (write R=d u, S=f u), again K=d squarefree. Both contradict 4|K.

Write R=1+q l, S=1+q t with l,t positive integers. Expanding K−1 yields q(l+t)+q² l t, so q|l+t. Thus l+t>=q and l t>=l+t−1>=q−1. In particular the exact stronger lower bound is
    K=1+q(l+t)+q²lt >= 1+q³ = 1+p^(3e).             (11)
The usual transfer without (9) only yields K>=1+p^(2e). For n,m∈[Xscale,2Xscale] and m−n>=4 this gives
    m−n >= log(1+p^(3e))/log(2 Xscale),
rather than the standard 2e log p/log(2Xscale). If p^(2e)>(2 Xscale)^3 the short gaps <=3 are already ruled out by the standard transfer; otherwise they are explicitly left outside this strengthened assertion. Equality in the product bound (11) requires {l,t}={1,q−1}; the inequality is sharp among unconstrained positive congruent factors R,S, not asserted sharp for actual factorial intervals.

This is an actual algebraic restriction on repeated owners in the negative canonical-length-four sector, and on every pair sharing their exact squarepart/kernel residue profile (9). It does not apply to unpaired generic owners or to repeated owners without the extra profile. In the negative CF case the separate restriction z|D−1 also bounds p^e by the smaller factorial squarefree kernel, so no high-height frequency claim is implied.
