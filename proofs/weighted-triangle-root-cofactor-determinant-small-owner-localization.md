# Weighted-triangle Veronese determinant for true roots and literal cofactors

A new exact local-frame construction amplifies the root-neighbor valuation relative to the cofactor-neighbor valuation, approaching the natural depth ratio e rather than weight one. A separate elementary polynomial-graph localization argument controls actual intermediate native or high-level-order owner rows, without requiring the relation to be linear in a cofactor.

## Statement and scope

Fix integer b≥2, monic nonconstant F∈Z[X] of fixed degree d, fixed integer e≥2. For large h put B=b^h, and consider actual factorizations

    F(B)=A^e C>0, A≥2, C≥1.

At nonbase primes q∤b allow retained actual divisors of the two nonzero root neighbors A±1 and of a fixed finite menu of nonzero-offset cofactor neighbors C−a (values nonzero). Within each menu assign a prime to at most one offset, counting the corresponding retained valuation; across menus sum their weighted contributions as below. Let M_R and M_C be the two total retained logarithmic masses, U the union support radical. Actual retained divisors and offsets per prime are arbitrary.

Choose any fixed integer J≥e and define

    I_J={(i,j): i,j≥0 integers, e i+j≤J},
    S_C=Σ_(i,j∈I_J) i,   S_R=Σ_(i,j∈I_J) j,
    θ_J=S_R/S_C.

Then S_C>0 and θ_J→e as J→∞. The combined threshold is

    M_C + θ_J M_R − θ_J log A,                      (1)

which can approach M_C+e M_R−e logA. When M_R is close to log A, this is substantially less demanding on the cofactor mass than the earlier unweighted threshold M_C+M_R−e log A. It still makes no claim that a generic owner supplies either retained mass.

Two results:
* **Named-effective pointwise**: fix γ<1 and 0≤a<1/6. If A→∞ and log A=o(h), then no sufficiently large actual row satisfies log U≤h^γ and (1)≥h/(log h)^a. The named EffectiveSubspace theorem (reported formally verified by its source) is the only non-elementary input here.
* **Unconditional intermediate-root census**: on R<h≤2R, fix 0<β≤λ≤1 and γ≥0, log A∈[R^β,2R^β], U≤R^γ, and (1)≥R^λ. Require that for a fixed actual A the number of qualifying h in each bin of width H0=floor(R^λ exp(−K logR/loglogR)) is O(1). Then such actual rows number at most

    R^(γ+1−λ+β+o(1)).                             (2)

In particular this is power-saving when λ>γ+β. The fixed-A condition holds for true native repeated prime roots in b^h±1 or F=Φ_D with fixed D when A=p prime, ord_p b=D h. It also holds for any fixed monic F with simple complex roots, independent signed shifts included, when A=p prime with p∤b discF and ord_(p^e)b>H0. For the latter, Hensel gives at most d roots mod p^e, and the order gives distinct b^h residues in the bin. Ordinary p>R^λ or surplus-depth p>R^λ automatically meets this by LTE; at the prescribed fixed e and exponential root scale, p>R^λ eventually. More generally the same fixed-A argument works whenever a prime power dividing A^e, away from the fixed discriminant and base primes, has order>H0. No assumption of this kind is silently made for high-index plateau owners.

## 1. Exact weighted triangular frames

Use the integer vector with coordinates

    B^r F(B)^i A^j,    0≤r<d, (i,j)∈I_J.            (3)

These are linearly independent as bivariate polynomials in B,A, because for fixed j the leading B degrees r+d i are all distinct and the monic F yields a triangular polynomial basis. The vector includes coordinate 1 and F(B). Its projective log height H_x lies between c h and C h, since A^e≤F(B) and degrees fixed.

At infinity use coordinate forms. For each base prime q|b replace B^r F(B)^i A^j by B^(r+d i) A^j. This is a linear basis change with integer entries and determinant ±1: for a given j, the allowed i range from zero through floor((J−j)/e), and all r=0,…,d−1 occur. Thus the polynomials B^r F(B)^i are the full triangular monic basis of all B powers through their largest degree. The guaranteed base valuations of B factors cancel the leading arch terms from B^r F(B)^i across q|b, since log F(B)=d logB+O_F(1/B). Any additional base valuations of A are simply ignored. The remaining arch cost is exactly d S_R log A+O_F,J(1).

At a nonbase retained prime assigned root offset d1=±1 and cofactor offset a0, use the full ordered frame

    B^r (F(B)−a0 A^e)^i (A−d1)^j.

Omit a translation if that menu is unassigned at q. This is a linear unimodular change of basis of (3): in expansion a term has F exponent l≤i and A exponent e(i−l)+k with k≤j, whose weighted degree e l+e(i−l)+k=e i+k≤J. The leading term has l=i,k=j, every other term decreases l or, if l ties, decreases the A exponent. Thus triangular with all diagonal entries one under lexicographic order for each r. The actual identity F(B)−a0 A^e=A^e(C−a0) guarantees at least i times the selected cofactor valuation, and (A−d1)^j guarantees j times the selected root valuation. Sum over the whole frame: gains are d S_C times retained cofactor log mass plus d S_R times retained root log mass. Across both menus both genuine valuations are credited, since the full simultaneous basis is independent.

Consequently arch cost minus guaranteed finite gains is at most

    d S_R(log A−M_R)−d S_C M_C+O_F,J(1)
       = −d S_C·(M_C+θ_J M_R−θ_J log A)+O(1).       (4)

Here θ_J=S_R/S_C; elementary sums give
    S_R=J³/(6e)+O_e(J²), S_C=J³/(6e²)+O_e(J²),
and hence θ_J→e. The constants in all conclusions may depend on e,J and the fixed menus. This construction genuinely changes the tradeoff relative to the earlier simple two-factor diagonal vector.

## 2. Pointwise named-effective exclusion when root log-height is sublinear

Use the named checked EffectiveSubspace theorem exactly as in the previous growing-support diagonal proof, primary statement
https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean
and verification report
https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/index.html .
No independent Lean rerun is claimed. The dimension and list of available forms in §1 are FIXED since e,J,d and offset menus fixed, independent of the number of selected primes. Their maximum coefficient height fixed. At finite places the vector (3) is primitive, and H_x≍h. From (4) the normalized local-frame product is ≤exp(−r_x H_x−c h/(log h)^a) under the claimed margin, where r_x is the number of coordinates. Choose t+1 a sufficiently large fixed multiple of (log h)^a (constant when a=0). The explicit threshold log B_t=O((t+1)^6(1+log(t+1))^7)=o(log h) for a<1/6. Thus B_t(1+h_L+logU+O_b(1))≤h^(γ+o(1))<H_x.

The named theorem yields a nonzero rational homogeneous relation on (3) of bounded projective coefficient height. By their polynomial independence this gives a nonzero integer polynomial H_0(B,A)=0 of fixed bidegree and bounded coefficient log height, after primitive normalization and fixed basis substitution. There are finitely many possible such polynomials. Write any one as Σ_{i=0}^D H_i(A) B^i with highest nonzero polynomial H_D. As A→∞, H_D(A) is a nonzero integer eventually. The other H_i(A) have log absolute size O(log A+1)=o(h). In particular the leading term has magnitude≥B^D, while all lower B powers combined are ≤B^(D−1) exp(o(h))=o(B^D) for D≥1, contradiction. If D=0, H_0(A) cannot vanish for infinitely large A. This proves the pointwise statement without an unsupported assumption of algebraic independence or use of a generic resultant lock on the nonlinear relation.

## 3. Elementary determinant grids with arbitrary fixed bidegree relation

For (2) put Z=R^β, G=R^λ. Bin h by width H0 as specified, split logA into a constant number of intervals of width sufficiently small εG (since Z≤G), and trim retained mass M_C+θ_J M_R=O(G) while keeping the gap in (1)≥G/2. Deleting a unit prime factor changes weighted mass by at most max(1,θ_J)log U=O(logR), so this trimming is valid. Fix U, offset assignments and round both retained valuation collections downward to a mesh εG/(1+ω(U)) with loss O_J(εG). Stars-and-bars costs constant^ω(U)=R^o(1) grids per U. The h-bin arch/base column extrema vary by O_F,J(H0), logA bin extrema by O_J(εG), and fixed determinant factorial loss O(1). Thus for small enough ε the exact product formula and §1 local frames force integer rank deficiency in each grid, as a nonzero square determinant would have total selected-place product<1 and omitted finite valuations nonnegative. There are R^(γ+1−λ+o(1)) grids in total.

In each grid choose any nonzero rational relation on the basis columns (3), by actual independent minors. Its substitution gives a nonzero polynomial H(B,A) of fixed bidegree. No bound on its coefficient sizes is needed for the next localization argument. This is useful because determinant minor relations may indeed have log heights O(R), not smaller than log A.

## 4. Polynomial graph localization at small A, even with huge coefficients

Here is a purely elementary general bound. Let H(X,Y)=Σ_(i∈I) H_i(Y) X^i be a nonzero polynomial of fixed bidegree over C, I the nonzero coefficient indices. Let Z→∞, and suppose actual h integers have A integer, 2≤A≤exp(2Z), and H(b^h,A)=0. Apart from O_deg(1) exceptional integer values of A, all such h lie in O_deg(1) intervals of width O_deg,b(Z), with the interval centers allowed to depend arbitrarily on H's coefficients.

For every nonzero H_i factor it over C as a nonzero leading coefficient times ∏(Y−α), with multiplicities. Exclude all integers A with distance<1 from ANY of these finitely many complex roots; at most two integers per root are excluded, independent of coefficient sizes. Thus remaining A ensure each H_i(A) nonzero. For roots |α|>exp(3Z), |A−α|/|α|=1+O(exp(−Z)); their log contribution is log|α|+O(1). For roots |α|≤exp(3Z) and nonexceptional A, 1≤|A−α|≤2exp(3Z), so their log contribution belongs to [0,3Z+log2]. Consequently uniformly over those A,

    log |H_i(A)| = c_i+O_deg(Z),

where c_i is the fixed log magnitude of its leading coefficient plus log magnitudes of its >exp(3Z) roots. If only one nonzero term there is no zero relation. Otherwise choose an index of largest magnitude |H_i(A)b^(ih)|; cancellation in the zero sum forces some other term to have magnitude at least the maximum divided by |I|−1. Thus for some distinct i,j∈I,

    |(i−j) h logb + c_i−c_j| ≤ O_deg(Z).

There are a fixed number of pairs, each defining an interval as claimed. Even with |I|=1, any actual A must be a root of H_i and hence exceptional. This proof does not assume sparse coefficient support, rational graph parametrization, or real-root simplicity.

Apply this lemma to each actual determinant grid. Nonexceptional A allow O(Z) distinct integer h total, independent of how many A values are possible per h. Exceptional A values contribute O(1) rows per grid by the explicit fixed-A privacy assumption. Thus each grid contains O(R^β) actual h rows. Multiply by R^(γ+1−λ+o(1)) grids to obtain (2).

For example β=.25, λ=.55, γ=.1 yield exponent .8. The earlier linear resultant-lock intermediate count with these parameters would give γ+2−λ−β=1.3, not a saving. The new nonlinear localization is therefore a genuine improvement for small subexponential roots with retained margin substantially above their log-height. The quantified gap and support conditions remain actual structural hypotheses, and neither fixed-shift squarefree-infinitude case is solved.

## 5. No high-order or native assumption needed for actual prime roots, including plateau owners

The preceding graph localization also gives a slightly weaker count without the fixed-A O(1) assumption. Keep all root, gap and support bounds from §3 and suppose only A=p is prime; F may be any fixed monic nonconstant integer polynomial. Then the unconditional count is

    R^(γ+1−λ+max(β, λ−β)+o(1))
       = R^(max(γ+1−λ+β, γ+1−β)+o(1)).              (5)

In particular this is a power saving if β>γ and λ>β+γ, with no exclusion of W plateau or other low actual order owners from the hypotheses.

The sole change is the exceptional fixed A values in §4. Such p are exponentially large in Z=R^β, so p∤b. Its ordinary multiplicative order r=ord_p b is at least log p/log b≥Z/log b, since p divides b^r−1. For an actual row F(b^h)≡0 mod p (indeed mod p^e), the degree-d monic polynomial has at most d roots mod p, with no simplicity assumption needed for this mod-p fact. Within an h bin of length H0, each such residue occurs at most 1+H0/r times. Thus each of the O_deg(1) exceptional fixed primes contributes O_d(1+H0/Z) rows, regardless of whether ord_(p^e)b is high, or whether the owner is native or ordinary. Nonexceptional values retain O(Z) localization. The number of actual rows per grid is O(Z+1+H0/Z)=R^(max(β,λ−β)+o(1)), giving (5). High-order actual roots still get the stronger (2) when λ−β>β.

There is also a composite-root version of (5) if F is separable with nonzero constant term and the number ω(A) of distinct prime factors is o(log R), uniformly. Indeed remove the part supported on fixed prime divisors of b, whose valuation in A^e|F(b^h) is bounded because for large h and each q|b one has v_q(F(b^h))=v_q(F(0)). Call the remaining coprime-to-b part A'. Its log height is ≥Z−O(1), so ord_(A'^e)b≥log(A'^e)/log b≫Z. For fixed A, roots of F modulo A'^e number at most C_F d^ω(A)=R^o(1), by CRT and simple-root Hensel uniqueness at primes away from the fixed discriminant. At a fixed discriminant prime q, there is still a uniform finite bound on root counts modulo every q^m: write D=Res(F,F')≠0 and use integral resultant Bezout. If m>2v_q(D), any root x mod q^m has v_q(F'(x))≤v_q(D); the strong Hensel lemma lifts to a q-adic root of F with distance depth at least m−v_q(D). There are at most d q-adic roots and at most q^v_q(D) residue classes mod q^m within this distance of each; for m≤2v_q(D) use the trivial fixed bound. Multiplying all finitely many bad-prime constants gives C_F. Thus each exceptional fixed A contributes at most R^o(1)(1+H0/Z) rows, and the same count follows. A bounded number of prime factors, arbitrary selected prime powers, satisfies the stated sparsity automatically.

These are direct actual isolated owner restrictions independent of their high-level order, but retain the weighted literal-neighbor mass assumption (1). No universal lower bound for that mass on actual W owners has been established.

## 6. Full base-prime root credit and flexible logarithmic root scales

The weighted basis has a further advantage over the earlier ordinary diagonal vector: it can retain the root-neighbor valuations at primes dividing b IN FULL, simultaneously with the base power cancellation. No cap by a base valuation or cofactor choice is needed for root mass itself. For each base prime q|b assigned A−d1, use the frame

    B^(r+d i) (A−d1)^j,    0≤r<d,(i,j)∈I_J.

First make the monic polynomial basis transformation B^r F(B)^i→B^(r+di) at fixed j, then translate A to A−d1; the latter stays within this basis because all exponents k≤j are allowed for fixed r,i. Both changes are triangular unimodular. The base B valuations remain exactly as before, and additionally the root valuation is gained j times. If no assignment use A^j unchanged. Therefore M_R may include the full retained valuations at all base primes, while M_C still uses nonbase primes only. All preceding conclusions remain valid with this enlarged actual M_R. The union support need not count the fixed base primes (or include them at constant factor cost), and their assignment menu costs are bounded constants. In particular actual native p−1 base-prime divisibility may be credited directly. This does not assert any forced large base-root mass at high isolated p.

A more flexible scale version of the unconditional graph-localization census also follows: let h∼R, log A∈[Z,2Z] with Z=Z(R)≥1, choose Z≤G=G(R)→∞, G≤R, and support radical U≤D_R≥1 with log(2D_R)=O(G). The margin is M_C+θ_J M_R−θ_J log A≥G. Here Z need not be a power of R. Bin h by width H0=floor(c G) for a sufficiently small fixed c>0 depending only fixed parameters; NO divisor-function shortening is needed for graph localization, because its fixed-A privacy is either assumed, Hensel-based, or bounded by order directly. The h-bin arch/base variation is O(c G), so the same determinant proof works with sufficiently small c and valuation/logA mesh constants. Trimming preserves weighted margin≥G/2 with weighted mass O(G): overshoot O(log U)=O(G) is admissible. There are O(1+R/G) exponent bins. For each support U, the assignment and valuation grids number at most K_0^ω(U) for fixed K_0 (absorb all fixed menu and mesh constants). The support/grid sum satisfies

    Σ_(U≤D_R) K_0^ω(U) ≪ D_R (1+log(2D_R))^K_1

for a fixed integer K_1, since an integer k≥K_0 gives k^ω(U)≤τ_k(U) (ordered k-factor divisor function) and its elementary counting sum is O(D_R(1+log(2D_R))^(k−1)). Base-prime assignments contribute only a fixed multiplicative constant.

The polynomial-graph lemma applies for any Z≥1 (all root and logarithmic comparison bounds adjust by absolute constants), giving O(Z+1) nonexceptional h per grid. Thus for true native prime roots, or any fixed-A O(1) privacy in the bin, the number of actual rows is bounded by

    O((1+R/G) D_R (1+log(2D_R))^K_1 (Z+1)).         (6)

For arbitrary prime roots A=p away from fixed base primes, or sparse composite roots with the bounded root-count property as in §5, replace the last factor by Z+1+G/Z (and multiply by the corresponding subpower root-count factor for growing composite support). Indeed ord_p b≥log p/log b≥Z/log b as before. For a genuine native prime root in Φ_D(b^h), p≥D h+1, so no small-base exception ever occurs for large h. For arbitrary prime roots with Z→∞ all fixed exceptions are eventually absent.

In particular for ACTUAL POLYNOMIAL-HEIGHT native p (log p∈[c_1 logR,c_2 logR], constants c_i>0; subdivide into a fixed number of factor-two bins), support radical U≤(logR)^u, weighted margin G≥(logR)^v with v>u+1, (6) is o(R). This includes margins only polylogarithmic in rank, rather than R^λ. The arbitrary plateau prime-root version is also o(R) when u<1 and v>u+1: the additional term contributes at most O(R (logR)^u (loglogR)^K_1/logR)=o(R). These exponent statements require no unproved estimate on the distribution of prime orders. They continue to require the actual retained weighted-neighbor margin; no density assertion of its occurrence is made.

Finally in the unconditional power-scale theorem one may state margin M_C+e M_R−e log A≥R^λ with β≤λ, instead of the finite-J ratio θ_J condition, after choosing J sufficiently large in terms of fixed e. Indeed if M_R−logA≤0, the discrepancy from θ_J−e is at most |θ_J−e| logA≤2|θ_J−e|R^β≤R^λ/4; if M_R−logA>0 and θ_J≥e the discrepancy helps. Even without using θ_J≥e, root mass is at most 2logA+O(1) from the two fixed neighbors, so |M_R−logA|≤logA+O(1). The same vanishing relative coefficient error is therefore absorbed by a fixed fraction of the margin. The flexible logarithmic-scale versions similarly permit the exact coefficient e after enlarging fixed J if G≥Z. This makes the improvement of the root-neighbor coefficient explicit.

## 7. Low-period exceptional graph roots: restore the stronger count for ALL actual roots of b^h+c

For the linear target F=X+c with fixed nonzero c, the stronger count (2) actually requires NO fixed-A privacy, primeness, ordinary depth, high-level order, or sparse composite support if λ>β. This is the genuine power-saving range when λ>β+γ. The proof uses the literal same-owner progression for each exceptional fixed A in the polynomial localization, and separates the very high q-adic contact levels rather than bounding their valuations by the full archimedean height R. It combines the previous source-progression mean with the actual grid's small list of assigned cofactor primes.

Retain all hypotheses of §3 with fixed e,J and logA∈[R^β,2R^β], λ>β, G=R^λ, Z=R^β, support U≤R^γ. The fixed-A bound is no longer assumed. In the flexible scales (§6), the same proof applies provided G≥C_{e,J}(Z+1) for a sufficiently large fixed constant, with grid bound

    O((1+R/G) D_R (1+log(2D_R))^K_1
                          (Z+1+log(2D_R))),        (7)

for arbitrary actual A (including plateau prime or nonsparse composite roots). In particular the logarithmic-root/polylog radical density exclusion now needs only v>u+1 as in §6, without the extra u<1 restriction for plateau.

Here is the needed fixed-A estimate inside ONE determinant grid, where the cofactor support and assigned offset a_q at each nonbase prime are fixed. Because M_R≤log|A−1|+log(A+1)≤2logA, the weighted margin M_C+θ_J(M_R−logA)≥G forces

    M_C≥G−θ_J logA≥G/2

for all sufficiently large R when λ>β, or for the stated flexible G constant bound. This holds equally with full base root credit, and all credited cofactor primes remain nonbase.

Fix an actual exceptional A from §4. The base-prime part A_b (all primes dividing b) is bounded uniformly at large h by fixed c: indeed for q|b, v_q(b^h+c)=v_q(c) eventually, and A_b^e divides the target. Remove it, A'=A/A_b coprime to b. The congruence A'^e|b^h+c is exactly one residue class h modulo L=ord_(A'^e)b, if it has any solutions, since gcd(b,A')=1. For A'=1 use L=1. This actual progression contains all qualifying rows for fixed A, and the fixed base-part divisibility imposes no additional class beyond a possible eventual finite threshold. If L exceeds the bin length H0, at most one row occurs. Otherwise there are T≤1+H0/L consecutive progression positions in the bin, and T L≪H0+1 (for finitely short bins the result is trivial).

Fix one nonbase cofactor prime q assigned an actual neighbor C_h−a_q with C_h=(b^h+c)/A^e. For q∤A, the valuation contact at level j is equivalent to b^h≡a_q A^e−c mod q^j. For q|A' let f=e v_q(A)≥e, then the corresponding congruence is modulo q^(f+j). If q|A' the RHS is a unit because q∤c (actual divisibility and q∤b). In either case a contact is empty or a single residue class of progression position modulo D_j=ord_(q^j)(b^L), respectively ord_(q^(f+j))(b^L). These D_j are nondecreasing and tend to∞, by the order-lifting lemma. Let j0 be the FIRST level with D_j0>T. At that level at most one progression row lies in the bin, and all deeper contacts are nested subsets of that one row. Remove this row if present. Repeating for each assigned q removes at most ω(U) rows total; any zero neighbor was ineligible anyway and may also be excluded.

For every remaining row and q, all contributions to v_q(C_h−a_q) are at levels j<j0, where D_j≤T. Each such level has at most T/D_j+1≤2T/D_j contacts in the entire contiguous progression-position interval. The exact LTE reciprocal-period sum from the source mean proof gives

    log q Σ_(j≥1) 1/D_j ≪_b L.

For q∤A this uses r=ord_q(b^L), w=v_q((b^L)^r−1), w logq≤r L logb, geometric extension beyond w (and the usual q=2 case). For q|A', b^L≡1 modq^f, f≥2, so D_j=q^max(0,f+j−w_L) with w_L=v_q(b^L−1)≥f, and the sum bound follows from w_L logq≤L logb. Thus across all remaining rows, the TOTAL logarithmic valuation mass from this one assigned q is O(T L)=O(H0+1). This is the decisive improvement over a crude endpoints error O(R) in a short bin: all levels with period beyond the bin were concentrated in at most one removed row per q.

Summing the assigned cofactor primes, the total actual cofactor retained mass over all remaining fixed-A grid rows is O((1+ω(U))(H0+1)), since retained mass is no more than the full valuations of the assigned literal neighbors. Each qualifying row requires M_C≥G/2, and H0=O(G), so at most O(1+ω(U)) such rows remain. Add the ≤ω(U) removed rows. This establishes O(1+ω(U)) qualifying rows per exceptional fixed A, regardless of its actual order or factorization.

The nonexceptional roots still localize to O(Z+1) h rows by §4. There are only O(1) exceptional A values from the polynomial relation, so each graph grid contains at most O(Z+1+ω(U)) rows. On the power scales U≤R^γ and Z=R^β with β>0, this is O(Z) since ω(U)=O(logR), recovering (2) without any privacy assumption. The same support sum and bins in §6 give (7). For logarithmic-height A and U≤(logR)^u, log(2D_R)=O(loglogR), the additional term is negligible compared to Z, so (7) is o(R) for v>u+1, irrespective of u.

This strengthening directly covers arbitrary actual repeated divisor roots A with A^e|b^h+c, including arbitrary composite or native plateau roots, under the weighted retained-neighbor margin. It uses no unconditional distribution result on the high-index owner itself and no named theorem. The cofactor-mass forcing M_C≥G/2 here is conditional on the large stated combined margin and does not establish that a generic owner has such a margin.

## 8. General separable polynomial target: q-adic root-ball replacement

The nested high-level trimming argument of §7 also gives the full stronger count (2) for any fixed monic irreducible F of nonzero constant term, with actual prime roots A or sparse composite roots ω(A)=o(log R). It no longer requires high-level order (5). The fixed-A actual rows split into at most R^o(1) progressions with a common period L, rather than one: after removing the bounded base-supported part of A as before, use L=ord_(A'^e)b and the at most C_F d^ω(A) roots of F mod A'^e by the simple-root/finite bad-prime Hensel argument in §5. For prime roots this count is bounded. If L exceeds H0, each progression gives at most one row, otherwise treat each as in §7. The following q-adic root-ball bound replaces the one-class linear congruences, even when the shifted cofactor polynomial has repeated roots.

Fix an assigned nonbase cofactor prime q and offset a_q. At cofactor valuation level j, the actual condition is

    F(b^h)−a_q A^e ≡0 mod q^(f+j),  f=e v_q(A)≥0.

The monic degree-d polynomial F(X)−a_q A^e factors over the algebraic closure of Q_q, with all d roots α integral in its extended normalized valuation v_q(q)=1. If v_q(F(x)−a_q A^e)≥f+j for integer x, then v_q(x−α)≥(f+j)/d for at least one α (sum of d valuations, with multiplicities). Any two INTEGER x assigned to that same root ball differ by q-adic valuation ≥(f+j)/d and hence by integer valuation ≥s_j=ceil((f+j)/d). Therefore all such integer x fall in at most d residue classes modulo q^s_j, without any discriminant or simple-root condition on F−a_q A^e. Empty root balls can be dropped.

Along a fixed actual h progression modulo L, these x=b^h residues give at most d t classes modulo D_j=ord_(q^s_j)(b^L), since q∤b. The sequence D_j is nondecreasing, tends to infinity, and each depth s occurs at most d times as j varies. For T positions in an h bin, the first j with D_j>T therefore has at most d actual contact rows; all higher-level contacts are nested subsets and can be removed by deleting those at most d rows. At every remaining level D_j≤T, at most d(T/D_j+1)≤2dT/D_j contacts occur. The same LTE sum over ALL s≥1 gives logq Σ_j 1/D_j≪_b,d L because each s is repeated at most d times. Thus the total truncated mass from the assigned q is O_b,d(T L)=O(H0+1), with at most d high-level rows removed. This holds for q|A and q∤A alike, and does not require the shifted polynomial's discriminant to be small or nonzero.

Sum over assigned primes and use M_C≥G/2 from the margin as in §7. Each fixed actual A now contributes O(1+ω(U)) rows per actual h progression and hence R^o(1)(1+ω(U)) across its R^o(1) progressions. The exceptional graph roots therefore still cost only R^o(1) rows, while nonexceptional h localize to O(Z). This gives exactly (2) in the power-scale case whenever λ>β, no longer requiring any actual prime-power order beyond the basic congruence. The flexible-scale bound (7) holds with its earlier sparse-composite root-count factor R^o(1), or without that factor for prime roots. Arbitrary composite roots without sparsity are covered by §7 for the linear target, where there is always just one actual progression. This completes the stronger general polynomial version.

AI-generated note with independent internal checks, not an unrestricted square-owner exclusion.
