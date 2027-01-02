# Shallow exact finite-span criterion and higher-dimensional quantitative affine fibers

2 January 2027. Continuation of previously audited exact six-exponentials ray theorem and quantitative line theorem:
- [exact kernel theorem](fixed-cubic-exact-antiray-zero-single-ideal-ray.md) (exact kernel for eligible ideals);
- [quantitative line theorem](fixed-cubic-quantitative-six-exponentials-shallow-ray-rigidity.md) (weighted approximate six exp, affine dimension one at log^4 precision).
The fixed cubic anti-ray construction and actual identities are from [deep anti-ray determinant sieve](plus3-composite-cofactor-erased-part-deep-antiray-determinant.md) §§1–7 (general §6). This note gives an exact arbitrary-shallow finite-span squarefree criterion without height or period restrictions, and reduces the required precision of constant-dimensional affine fibers to log^(2+ε) for any fixed ε>0. No fixed-shift closure claimed.

## 1. Universal exact kernel contrast and finite-span restriction

Retain complex pure cubic F=Qβ, β³=c b^(2r) noncube, b even, c odd signed coprime to b, class exponent J, and primitive λ on fractional ideals prime to2. For an arbitrary such fractional ideal I set (γ)=I^J and define contrast c(I)=v((γ³/N_F/Q γ)). This is well-defined independent of global unit change and additive. At any rational q its coordinates over primes P|q are
  J (3 v_P(I) − e(P/q)∑_(P'|q) f(P'/q) v_(P')(I)).
For eligible ideals supported on one degree-one prime above each q>3 unramified, the earlier (2Ja,−Ja,...) formula holds. These contrast vectors have finite support and vanish on rational ideal factors.

The exact zero six-exponentials proof in the previous note did not need eligibility for the rank bound, only to identify proportional vectors with a primitive selected ideal ray afterwards. Indeed for λ(I)=0, log of δ(γ)=γ³/Nγ is collinear with log ε. If any two arbitrary λ-zero ideals have independent contrast vectors, ε and both normalized global elements are multiplicatively independent modulo torsion (take ideals). Their log scalar ratios 1,s1,s2 are Q-independent by injectivity of logarithm after powering in the dyadic domain. The two chosen conjugate ε logs are Q-independent by the archimedean permutation argument. Classical p-adic six exponentials then contradicts the log collinearity, as in the previous exact proof (all elements dyadic units by ideal support). Therefore:
  span_Q { c(I) : I fractional prime to2, λ(I)=0 } has dimension ≤1. (A)
If nonzero, choose one nonzero vector spanning it; its rational-prime support S_* is fixed and finite, depending only on F and the λ normalization (if zero, S_*=∅). This is a universal support, independent of all actual exponents and of any marker choices. No computability of S_* is asserted.

Let M_1,...,M_s be any finite menu of fractional ideal markers prime to2, supported on rational primes in a finite set S. If an eligible I obeys
  λ(I) ∈ span_Q {λ(M_1),...,λ(M_s)},                         (B)
then clear denominators in this exact equality: for D≥1 and integers a_j, the ideal I^D ∏ M_j^(−a_j) is λ-zero. Its contrast is supported on S_* by (A). For q outside S∪S_* the contrast D c(I) must therefore be zero, and eligibility means I is absent there (its unique selected degree-one exponent would give a nonzero contrast). We obtain the exact shallow restriction:
  (B) ⇒ rational support(I) ⊂ S ∪ S_*.
There is no bound on the rational coefficients in (B), no height restriction, and no requirement that λ(I) be small or deep. This is stronger than the exact zero criterion, which uses S=∅.

In an actual simple-root row N=b^(3k+r)+c=Tz², with selected ideals I_T,I_z as before, native value v_k=Jℓ(1+b^kη), η=b^r/β, the exact identity is
  v_k − λ(I_T)=2λ(I_z).
Hence the shallow complementary finite-span condition
  v_k−λ(I_T) ∈ span_Q {λ(M_j)}                              (C)
confines the entire erased-part support to S∪S_*. It forces z=1 on any exponent progression avoiding odd prime-square contacts in that finite set. For the actual dyadic +3 family this can always be done even with a fixed n residue modulo6: choose n0∈{0,1,2,3,4,5} in that residue, and require n≡n0 modulo lcm(6, ord_(p²)2 for p>3 in S∪S_*). The respective 2^n0+3 are 4,5,7,11,19,35, none divisible by any odd square. Thus the progression has no such selected square owner. The field r is unchanged and n may be arbitrarily large. For other b,c the same conditional conclusion applies on any progression that avoids the chosen finite supports (it need not always exist for arbitrary shifts).

An especially direct row-wise form lets the marker menu vary: take M_j=P_q for q|T, the actual selected parity-kernel factors. If the native value v_k itself belongs to span_Q{λ(P_q):q|T}, then the condition holds, and **every erased prime outside T lies in the fixed finite S_***. Consequently outside the finite square-contact bank S_*, this exact cofactor-span condition rules out even-depth owners (in particular arbitrary depth-two singletons) at any height. If T and z are coprime, it forces z=1; otherwise odd-depth repeated primes in T are still permitted. This is an actual composite-cofactor restriction with arbitrary many factors and arbitrary shallow labels. Indeed for different selected rational prime supports outside S_*, their anti-ray labels are Q-linearly independent, since a relation would have a nonzero contrast outside S_*. This is not a way to infer the native membership without knowing the cofactor factor labels; no claim it occurs infinitely often is made.

## 2. Higher-dimensional approximate affine rank at log^(2+ε) depth

Let a≥2 be any fixed integer (number of independent contrast directions to be excluded). There is a constant C_(F,a) such that for Z≥2 and
  h ≥ C_(F,a) (1+log Z)^(2+2/(a−1)),                       (D)
the contrast vectors of all eligible ideals of norm≤Z in ANY one target residue of λ modulo 2^h lie in an affine rational space of dimension at most a−1. In the zero target include identity, so the space may be linear. For a=2 this is the already audited quantitative affine line theorem; we generalize the same weighted grid argument. Constants allowed to depend on fixed a, not uniform for growing a. In particular for any ε>0, take a sufficiently large fixed a with 2/(a−1)≤ε; at precision h≥C_(F,ε)(1+log Z)^(2+ε), all target fibers have bounded affine rank.

Assume a+1 eligible ideals with common label residue yield a independent contrast differences from the first. Take their a fractional ratios I_j, with generators γ_j formed as ratios of balanced norm≤Z ideal generators to class exponent J. Their normalized norm-one elements δ_j=γ_j³/Nγ_j have logarithmic heights O_F(log Z), integral at dyadic places, and v2 λ(I_j)≥h. Put t=ceil(1+log Z). The independent contrast vectors imply ε,δ_1,...,δ_a multiplicatively independent modulo torsion. By the same trace-zero log projection as the earlier quantitative line proof,
  log δ_j=s_j log ε + error_j, s_j∈2^(−C)Z_2,
all conjugates of error_j have rational dyadic valuation≥h−C, since L(log δ_j)=3λ(I_j). Constants depend only on field (and fixed a for harmless sums). Choose fixed power M0 and scale 2^C as before so that b_i=2^(−C) log(ε_i^M0), i=1,2, are deep enough for exponentials on the closed radius-two disk. At integer vector (m,u_1,...,u_a) define
  x=2^C(m+∑ s_j u_j) ∈ Z_2,
  A_i=ε_i^(M0 m) ∏_j δ_(j,i)^(M0 u_j).
Then A_i differs from exp(b_i x) by valuation≥h−C uniformly in all integer exponents. Denominators of these fixed underlying algebraic elements can be cleared by one odd rational integer of log O_a(t), since generators are ratios of balanced algebraic integers with odd norms. All points lie in the fixed normal closure of F.

For integer B≥1 take the weighted box
  G_B={0≤m<t B, 0≤u_j<B for each j=1,...,a},
of size t B^(a+1). The algebraic coordinates A_i have height O_a(Bt). Distinct vectors have distinct first coordinates by multiplicative independence; if h≫B t, elementary norm bounds applied to the ratio minus1 and its close exponential imply all parameters x are distinct, pairwise separation valuation ≤C_a B t. For fixed (u_1,...,u_a), eligible integer m values in valuation class l around any fixed parameter differ by multiples of 2^max(0,l−C). Summing over B^a choices and l up to O_a(Bt) shows the aggregate Lagrange denominator loss is
  ∑_(x'≠x in G_B) v2(x−x') ≪_a t B^(a+1).
This is the exact analog of the rank-three weighted bound.

Take N=ceil(C_N t^(1/(a−1))) with sufficiently large constant C_N depending on a,F. Choose individual polynomial degree L=ceil(C_K sqrt(t N^(a+1))) with fixed C_K making unknown coefficients at least twice the number of rational linear conditions from exact algebraic vanishing on G_N. Clear denominators simultaneously (each monomial coordinate exponent ≤O(LN) at δ's of height O(t) and ε exponents≤O(LtN)), so the integer linear-system entries have magnitudes exp(O_a(LNt)). Short integer kernel pigeonhole gives nonzero P(X,Y) with
  log(max(2,|coeff P|)) ≪_a L N t,
vanishing on every algebraic A-point of G_N.

The elementary torus Bézout zero bound works in any fixed group rank a+1 here. The elements g0=(ε_1^M0,ε_2^M0), gj=(δ_(j,1)^M0,δ_(j,2)^M0) generate a free rank-(a+1) multiplicative group. Every nonidentity element has multiplicatively independent two coordinates by the same norm-one conjugate archimedean argument. Hence no nontrivial group translate stabilizes a nonmonomial Laurent factor. At most (2L)^2 bad translates yield common nonmonomial factors of P and a translate of P. A translate box of side floor(B/2) in each u and t floor(B/2) in m has t floor(B/2)^(a+1) points, larger than (2L)^2 for B>C_a N. If P vanishes on G_B, choose a good translate from that box; both polynomials then vanish at all points of the same half box, contradicting the Bezout bound 4L². So the largest integer M≥N with all G_M algebraic evaluations zero satisfies M≤C_a N, and a nonzero algebraic evaluation in G_(M+1) has
  v2(P(A_1,A_2)) ≤ C_a L M t
by denominator-cleared integer norm (the denominators are odd).

For f(x)=P(exp(b1 x),exp(b2 x)) analytic on radius2 disk with Gauss norm≤1, at every G_M parameter the algebraic zero gives v2 f(x)≥h−C. Their aggregate denominator bound allows exact Lagrange interpolation Q on these K0=t M^(a+1) points with every coefficient valuation≥h−C_a t M^(a+1). Under (D), choose its constant large enough that this exceeds 2K0 and separation hypotheses hold: t N^(a+1)=O_a(t^(2+2/(a−1))). Thus Q Gauss norm≤1 on radius2, and f−Q has K0 distinct exact zeros in the unit disk. Nonarchimedean Schwarz (factor out the linear factors, compare Gauss norms at radii1 and2) gives v2 f(x)≥K0 at every |x|≤1. Transfer via approximate algebraic coordinates at the nonzero evaluation of G_(M+1), yielding
  t M^(a+1) ≤ C_a L M t, i.e. M^a≤C_a L.
But M≥N and N^a/L≈C_K^(-1) N^((a−1)/2)/√t, exceeding C_a when C_N is sufficiently large. Contradiction. This proves (D) and the affine dimension bound by taking a independent ideal contrasts from the common target fiber. It is exactly the earlier weighted proof with a fixed number of δ parameters; no new uncontrolled constants in growing dimension are required.

## 3. Direct actual exponent consequences of bounded affine rank

In a target fiber satisfying (D), let the affine dimension be d0≤a−1. Choose d0+1 seed contrast vectors spanning it. Their ideal supports contain the support of every eligible ideal in the fiber: outside their union every coordinate of each seed is zero, so every affine combination is zero. Also some d0 coordinates of the finite-dimensional contrast vector space give an injective projection on its affine span. Such coordinates exist by Gaussian elimination on the finite union of seed supports (if d0=0, fiber singleton). Each coordinate takes integer values of size O_F(log Z) since prime exponents ≤log2 Z. The contrast map is injective on eligible ideals (recover each selected prime from its single positive coordinate). Hence
  #eligible ideals in one target fiber ≪_(F,a) (1+log Z)^(a−1).
For actual singleton exact square owners (I_z is a degree-one prime ideal of norm p), there are at most a distinct rational owner primes in a fiber, since selecting one contrast vector for each distinct rational p gives disjoint supports and affine independence. There are at most 3a selected prime ideals (three orientations per p at worst). In the a=2 case the previous sharper at most two selected singleton ideals remains valid.

Apply to actual rows n=3k+r, R≤k≤2R in one fixed admissible r, z≤R^A, and period ord_(z²)b≥R^κ (or sufficient native period proxy from previous note), fixed A,κ>0. Take h=C_(F,a,A)(log R)^(2+2/(a−1)). The native value v_k has exact valuation e k+κ0≫h. Therefore the actual complementary label λ(I_T) mod2^(h+1) determines a single λ(I_z) residue mod2^h, as before. For any target residue, the number of actual rows is at most
  O_(F,A,a)((log R)^(a−1) (1+R^(1−κ)))
because each fixed erased norm imposes a unique exponent congruence mod ord_(z²)b; for singletons the polylog factor can be replaced by 3a. Any target menu multiplies this bound by its cardinality. These are bounds on arbitrary shallow complementary labels, not just deep-zero labels, at precision log^(2+ε) with fixed affine rank depending on ε. In the exact higher-depth cofactor sector the rank-one clustered consequence from the previous theorem still applies, since that sector has much more than log^4 precision.

This does not show that the actual shallow cofactor label set is small, or that every square owner lies in a fixed exact finite-span cofactor profile. The unrestricted isolated-owner case remains open. No priority claim.

## 4. Growing affine rank: near-square-logarithmic precision with explicit dimension dependence

The constants in §2 can be tracked uniformly in the number a of independent contrast directions, while keeping the number field, class exponent, and anti-ray functional fixed. This yields a near-optimal exponent 2+o(1) in the precision of the target-fiber rank bound. We spell out the dependences rather than invoking the fixed-a statement with growing a.

Put t=ceil(1+log Z) and a≥2. Balanced ideal generators and their norm-one ratios have height O_F(t) uniformly for each of the a directions individually. In the log decomposition the coefficients s_j lie in one fixed compact rational 2-adic ball and each error has precision h−C; summing a of them with integer exponents costs NO extra dyadic valuation by the ultrametric inequality. Thus the constants in the approximate character comparison and convergence normalization are uniform in a.

For the weighted box G_B, m<tB, u_j<B, the heights of each coordinate and of any distinct-coordinate ratio are bounded by C(a+1)Bt in logarithmic scale, because there are a terms each of height O_F(t), plus the fixed unit term. Provided h≫(a+1)Bt, parameter separation is consequently O((a+1)Bt). Using the same count over the B^a choices of the u_j and m congruence classes, the aggregate separation at a single node is bounded by
  C(a+1) t B^(a+1).
The constants here depend only on F: for integer valuation l≥C each u-tuple has O(tB/2^(l−C)+1) possible m, and the maximum l is bounded by C(a+1)Bt. Rounding small l contributes O(t B^(a+1)).

Choose degree L=ceil(C_K sqrt(t N^(a+1))) for a fixed C_K depending only on the fixed normal closure degree (not a), so that unknowns ≥2 times the number of rational equations on the exact algebraic grid G_N. The denominator for all δ_j conjugates can be taken as the product Q of the a individual odd rational denominators (with fixed M0 absorbed), log Q≤C a t. The common denominator Q^(2LN) clears every monomial evaluation on G_N because each δ_j occurs with exponent at most 2LN in a monomial. Archimedean values after clearing have logarithmic size O((a+1)LNt). The short integer kernel bound then gives log coefficient size O((a+1)LNt), since log number of variables is O(log t+(a+1)log N), negligible in this bound. These constants are again fixed-field constants.

The largest vanishing grid parameter M satisfies M≤C1 N with C1 independent of a. Indeed the bad translates bound is (2L)^2 irrespective of dimension a+1, while a half-box of B≥C1N has at least t floor(B/2)^(a+1) points. Choose an absolute C1 large in terms of fixed C_K so this exceeds 4L² for every a≥2 and N≥2 (the ratio grows at least as (C1/3)^(a+1)). The same torus stabilizer/Bezout argument applies, with both translate and intersection boxes having this cardinality.

At that M the Lagrange interpolation correction loses at most C(a+1)t M^(a+1) valuation, by aggregate separation, including the correction polynomial's degree when taking its radius-two Gauss norm. It is dominated if
  h ≥ C (a+1) t (C1 N)^(a+1).
Schwarz then gives valuation ≥t M^(a+1) at the next nonzero algebraic point, whose norm height bound is C(a+1) L M t. The contradiction follows when M^a>C(a+1)L. It suffices to choose
  N=max(2, ceil[(C2 (a+1)^2 t)^(1/(a−1))])
for a fixed large C2, since N^a/L ≍ N^((a−1)/2)/sqrt t.

Now take a=max(2,ceil(sqrt(log(2t)))). The logarithm of the sufficient precision above is at most
  2 log t + 2 log t/(a−1) + O(a+log(2a)+1)
because N≤2(C2(a+1)^2 t)^(1/(a−1)) in this range. Thus some fixed field-dependent C3 gives the sufficient bound
  h ≥ t² exp(C3 sqrt(log(2t))).
Under this precision every arbitrary target fiber of eligible ideals norm≤Z has affine dimension ≤a−1=O(sqrt(log(2+log Z))). The proof is the same independent-contrast contradiction with this chosen a and tracked constants. In particular a singleton target has at most 3a possible selected prime ideals, and the entire composite-ideal fiber has at most
  exp(O((log(2+log Z))^(3/2)))
eligible ideals by projection to at most a−1 varying integer contrast coordinates of size O(log Z) (the constants in the coordinate size are fixed because J fixed). The fiber is supported on the union of at most a seed ideal supports.

For actual polynomial square parts z≤R^A, this precision is (log R)² exp(O(sqrt(loglog R))), and the target-menu/long-period bound of §3 can use an O(sqrt(loglog R)) singleton multiplicity or exp(O((loglog R)^(3/2))) general composite multiplicity. This is subpolynomial in R and valid for arbitrary shallow target labels at this near-square-logarithmic precision. The restriction still does not assert that all actual cofactor labels lie in a sufficiently small target menu.

## 5. Approximate finite-span compensation: a direct shallow high-owner exclusion without target menu counts

The higher-rank theorem applies more strongly to approximate marker spans than does enumeration of possible scalar targets. The proof of §2 used only a collection of bounded-height dyadic-unit generators γ_i whose normalized norm-one contrast vectors are independent and whose anti-ray labels vanish modulo 2^h. Nothing in the weighted grid, multiplicative independence, torus stabilizer, or interpolation proof required the underlying ideals to be integral or eligible. Thus it gives the following exact rank bound on arbitrary compensated fractional ideals: if their norm-one algebraic generators have logarithmic heights ≤t (up to a fixed factor), and all λ labels are divisible by 2^h with
  h≥C_(F,a) (1+t)^(2+2/(a−1)),
then their contrast vectors span dimension ≤a−1 over Q. In the tracked growing-a version, h≥(1+t)² exp(C sqrt(log(2+t))) suffices for dimension O(sqrt(log(2+t))). For a collection not given by integral ideals of bounded norm, the needed hypothesis is on the generators' heights, not merely signed rational norms. The proof uses exactly those generators. Since all are dyadic units, odd denominators can be cleared in the fixed number field with logarithmic size O_F(t) (fixed integral basis coordinates, or for the actual products below explicit rational denominators from norms).

Now choose a finite menu of marker ideals M_i prime to2, with selected global generators g_i of M_i^J and rational support union S. The menu may depend on the size range R, and S can be very large. Assume actual polynomial square parts z≤R^A. For each row in a collection suppose there exist arbitrary integers a_i=a_i(n), with weighted size bound
  ∑_i |a_i| (1+h(g_i)) ≤ t0,
and with the **actual shallow complementary label** satisfying
  λ(I_T) ≡ ∑_i a_i λ(M_i) mod 2^h.                         (E)
Here h(g_i) denotes global logarithmic height, not the precision h. No restriction on the number of distinct scalar target residues across rows or cardinality of the coefficient menu is imposed beyond the weighted height bound. Assume h≤native digit e k+κ, so v_k≡0 mod2^h, as holds for all k∈[R,2R] when h=o(R). The actual equality v_k−λ(I_T)=2λ(I_z) now gives
  λ(I_z² ∏ M_i^(a_i)) ≡0 mod2^h.                           (F)
The compensated fractional ideal in (F) has an explicit generator of its Jth power: γ_z² ∏ g_i^(a_i), where γ_z is balanced generator of I_z^J. Its height, and that of its norm-one normalization, is O_F(1+log z+t0) by the standard multiplicative height inequalities; all are dyadic units since the ideals are coprime2. In particular there is no enumeration of the coefficient choices and no need to divide the target by2. Put t=C_F(1+A logR+t0), a uniform logarithmic generator height bound.

Apply the rank bound to the **entire collection of compensated ideals** in (F). Project their contrast vectors to coordinates above rational primes outside S. The marker terms vanish there, so the projected vectors are exactly 2c(I_z) restricted to those primes. Their span therefore has dimension ≤a−1 under the fixed-a precision bound above, or dimension O(sqrt(log(2+t))) under the growing-rank precision. Choose at most that many actual seed rows whose projected contrast vectors span the others. Since any coordinate outside the union of their outside-S erased supports is zero in every seed, it is zero in every actual erased ideal's contrast. Eligibility then forces all outside-S erased primes to occur in the union of those few seed erased supports. This is stronger than bounding the number of label fibers: all rows whose complementary labels can be approximated by the given common marker span with the height budget share a small *rational prime bank*, even though the coefficients and scalar target residues vary across rows.

Suppose in addition every counted row has at least one erased prime p outside S with p≥R^κ, κ>0, and with ord_(p²)b≥R^ξ for fixed ξ>0 (ordinary p implies ξ=κ). Each seed's z≤R^A contains at most A/κ such primes. Hence their union contains O_{A,κ}(a) high primes in fixed-rank case, or O_{A,κ}(sqrt(log(2+t))) in growing-rank case. Each such p can occur as a square owner on at most O(1+R^(1−ξ)) exponent rows, since its actual p² contacts form one residue class modulo ord_(p²)b. Counting by this finite union proves the direct density bound
  # counted rows ≪_(F,A,κ,a) a (1+R^(1−ξ))                (fixed rank),
  # counted rows ≪_(F,A,κ) sqrt(log(2+t)) (1+R^(1−ξ))      (growing rank).
In particular any such approximate low-height shallow marker-span profile, with sufficient precision for its generator height budget, is incompatible with a positive-density set of polynomial-sized high ordinary erased owners outside the marker prime set. No assumption that scalar target values are few, and no cofactor deep-zero condition.

Examples of rigorous ranges where the native digit is still zero at the precision:
* Fixed finite markers and |a_i|≤(log R)^B: t is polylogarithmic, so either precision threshold remains o(R).
* Marker menus on growing prime bank S (for example selected generators over small primes), provided the weighted total t0≤R^θ with any fixed θ<1/2. The growing-rank threshold is R^(2θ+o(1))=o(R) (choose h large enough but ≤native digit); the count is O(sqrt(log R)(1+R^(1−ξ))), despite allowing S and coefficient choices to grow. No coefficient menu enumeration or global label entropy bound is needed.
* One may use the identity ideal as every marker, reducing to the deeply aligned erased-part sector. More generally exact finite-span relations with unrestricted coefficient magnitude are handled separately by §1 (finite universal kernel support, no precision/height restriction).

This is a nontrivial direct high-owner exclusion for a genuinely shallow cofactor-profile approximation sector, but no proof that generic actual cofactor labels have such bounded-height compensations. In particular it does not resolve the unrestricted isolated-square-owner case.

### No ordinary-owner assumption needed for density-zero marker-compensated rows

In the approximate span application of §5, one can weaken the high-owner condition to just p≥R^κ outside S for fixed κ>0, allowing all wild primes without any lower power bound on their contact period. Indeed ord_(p²)b≥ord_p b≥log_b(p+1)≳_{b,κ} log R, since p divides b^(ord_p b)−1. The rank bound confines all such primes to at most O_{A,κ}(a) in the fixed-rank case or O_{A,κ}(sqrt(log(2+t))) in the growing-rank case. A fixed high p contributes at most O(R/log R) integer exponent rows. In the growing marker budget t≤R^θ, θ<1/2 (or any t polynomial in R with the precision hypothesis satisfied), the total is therefore O_{b,A,κ}(R/sqrt(log R)), density zero, and fixed rank gives O(R/log R). No ordinary/wild assumption remains.

For PRIME exponent rows n (in any fixed admissible residue r), the same small prime bank bound is relative-density-zero as well. Write D=ord_(p²)b≥c logR. If D>sqrt R, each contact progression gives at most O(sqrt R) rows of any kind. If D≤sqrt R and the contact class is not reduced, it contains at most one prime exponent (a prime in that class must equal the fixed gcd of the class with D). If reduced, Brun–Titchmarsh in an interval of length O(R) gives O(R/(φ(D) log R)) prime rows. The standard lower bound φ(D)≫D/loglog(3D), uniformly in D≤sqrtR and D≥c logR, gives in particular O(R loglog R/(log R)^2) prime rows per high p (use the monotonicity of x/loglog(3x) for large x). Multiplying the worst-case by O(sqrt(log R)) primes yields
  O_{b,A,κ}(R loglog R/(log R)^(3/2)) = o(R/log R).
The extra O(sqrt(R log R)) contribution from D>sqrt R is smaller. For fixed a, replace sqrt(log R) by a constant. Thus the approximate shallow marker-span condition cannot cover a positive relative density of prime-exponent rows with polynomial z and any high outside-marker square owner ≥R^κ, even if all such owners are wild. This uses only a standard analytic prime-count upper bound after the deterministic small-prime-bank deduction, not equidistribution of the actual owners.
