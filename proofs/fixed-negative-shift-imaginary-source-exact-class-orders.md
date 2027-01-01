# Exact oriented imaginary class orders for fixed negative shifts of prime powers

*AI-assisted research note, 1 January 2027; no priority claim. Uses classical Lucas–Lehmer primitive-divisor results and the existing pointwise parity-kernel theorem. The result identifies the exact ordinary ideal class of the oriented prime above the base, for an arbitrary actual squarepart. It does not prove fixed-shift squarefree infinitude.*

Prior work includes the classical imaginary-class divisibility literature (Cohn for dyadic unit shifts; Chakraborty–Hoque–Kishi–Pandey, JNT 2018, [arXiv:1710.03662](https://arxiv.org/abs/1710.03662); related Lehmer methods [arXiv:2210.00561](https://arxiv.org/abs/2210.00561)) and the repository's [earlier negative-shift class-order theorem](negative-odd-shift-imaginary-class-orders.md) on sampled exponents or small squareparts. The following has no sampled-exponent or squarepart restriction.

## Part I. General fixed negative shifts

Fix positive integer c=r d0² with r positive squarefree. Let F=q^n with q prime coprime c and F>c. Write F−c=B²D>0, D positive squarefree. If q=2 then c is odd, set δ=2 and λ0=2; if q odd set δ=0 and λ0=1. Define N=n−δ>0, J=Q√(−rD). The actual oriented prime P over q in J has **exact** class order
    ord[P] = N       if r=1,
    ord[P] = 2N      if r>1,
for all sufficiently large n. This holds uniformly across primes q coprime c (threshold may depend on fixed c), including all dyadic exponents not only sampled prime factors. No assumption on squarepart B or its actual owners. The fixed-prime squarefree-kernel lower bound is unchanged in exponent; this is exact ideal class saturation, not a generic squareowner exclusion.

We freely require D>4 below: the [pointwise kernel theorem](shifted-powers-pointwise-square-kernel.md) gives D≫_c n²/log²(2n) uniformly prime q, so D>4 holds uniformly for sufficiently large n. This also ensures rD squarefree >4 because gcd(c,F−c)=1 from q∤c, and global units of J are ±1. If q divides c, first strip its fixed power and apply to the normalized shift/row if desired; no unnormalized q-splitting claim here.

### 1. Exact ideal relation for both base parities

Take
    α=(r d0+B√(−rD))/λ0.
For odd q integral in Z[√−rD]. For q=2, B,d0 odd, D≡−r mod8, thus −rD≡1 mod8; α belongs to the maximal ring with half-integer basis. Its norm is rF/λ0² = r q^N and trace 2r d0/λ0, prime to q. At q the radicand −rD has the square nonzero residue (r d0/B)^2 if q odd, while q=2 splits by the same mod8 argument. Hence only one orientation P divides α, valuation N; the other is a unit. Every rational ℓ|r is ramified in J and norm α has valuation exactly one there, since q∤r. Thus
    (α)=P^N R,     R=∏_(ℓ|r) P_ℓ,     R²=(r).
If r>1, R is nonprincipal: a rational generator would have square rational norm r, impossible; a nonrational integral generator has norm ≥rD/4>r, impossible. So [R] exact order2, d=ord P divides2N but not N. Let k=2N/d, then k odd and d even. If r=1, R=1 and d|N, k=N/d arbitrary.

### 2. Nonsquare shift r>1: Lehmer pairs force bounded odd defect, then exact saturation

Take integral γ generating P^d, Norm γ=q^d, trace Q=γ+barγ a nonzero rational integer prime to q (unit at one q orientation, conjugate divisible q). Equality of ideals yields
    α²/r = σ γ^k ,    σ=±1,
because α²/r integral (R²=(r)) and its ideal P^(2N). In L=J(√r) of degree at most4 take
    β=α/(√r γ^((k−1)/2)).
Then β²=σγ, hence β algebraic integer. With bar denoting complex conjugation fixing √r, βbarβ=q^(d/2)=Z positive integer. Moreover
    S=(β+barβ)²=σ Trγ +2 Z
is positive nonzero rational integer prime to q. (Zero sum would make ratio −1, impossible by the distinct q valuations of β²=σγ.) The ratio β/barβ is not a root of unity because its square γ/barγ has unequal q ideal valuations. Thus (β,barβ) is a Lehmer pair: sum-squared and product are nonzero coprime rational integers, and ratio not root unity. Also because k odd,
    β^k = σ^((k−1)/2) α/√r,     (β^k+barβ^k)² = C := 4c/λ0²
(a fixed positive integer). The symmetric trace quotient
    A=(β^k+barβ^k)/(β+barβ)
is an integer polynomial in S,Z, since k odd (ordinary trace recurrence with trace β+barβ and norm Z). It satisfies A² S=C. In particular S ranges over finitely many positive integer divisors of C and A over finitely many integers.

We show k bounded ONLY in terms of fixed c, using the Bilu–Hanrot–Voutier theorem on primitive divisors of Lucas and Lehmer numbers: J. reine angew. Math. 539 (2001), 75–122, doi:10.1515/crll.2001.080; every term of index >30 has a primitive divisor. The Lehmer terms for odd t are (β^t−barβ^t)/(β−barβ), and for even t use denominator β²−barβ². Because k odd,
    U_(2k)=U_k A.
A primitive divisor ℓ of U_(2k) cannot divide U_k, hence divides A and therefore fixed C. If 2k≤30, k≤15 already. Otherwise BHV assures such ℓ. It is not q since q∤C. By definition a primitive Lehmer divisor does not divide (β²−barβ²)², so the denominator factors β±barβ are units at any prime over ℓ. Both β,barβ units there because product Z is q-power. Reduce at a prime of L above ℓ: ratio β/barβ has exact multiplicative order 2k. Indeed its 2k-th power is 1, and if a smaller positive exponent t had power1, then the relevant odd/even Lehmer denominator remains unit, making ℓ divide U_t, contrary to primitivity. Residue degree of L at ℓ at most4, so
    2k ≤ ℓ^4−1 .
Thus k≤max(15, (P_max(C)^4−1)/2) where an empty prime set contributes 0. This is a finite bound depending only c, with no q or n dependence.

For a fixed odd k>1, the trace quotient polynomial A=P_k(T,Z)/T, T²=S, has degree (k−1)/2 in Z with leading coefficient ±k (from the recurrence P_0=2,P_1=T,P_j=T P_(j−1)−Z P_(j−2)). Since S and A have finitely many possible values from A² S=C, the integer Z=q^(d/2)=q^(N/k) lies in a finite set for this fixed k. The bounded finite list of k>1 gives finitely many pairs (q,N), since each pure prime power Z>1 uniquely determines q and N/k. Hence outside that absolute finite set for fixed c, k=1 and d=2N. In particular for q=2 this gives exact d=2(n−2) on EVERY sufficiently large exponent, not merely prior prime-indexed exponent samples. It supplies no generic p² scarcity because the identified principal α already contains the actual cofactor.

### 3. Square shift r=1: Lucas argument; exactness at all sufficiently large exponents

Now α=(d0+B√−D)/λ0, Norm q^N, Trace A0=2d0/λ0 nonzero fixed integer prime-to-q. Let d|N, k=N/d, P^d=(γ), Norm q^d, α=±γ^k. Pair (γ,barγ) is Lucas: coprime nonzero rational trace and norm as above, ratio nonroot. Since Trγ^k=±A0, for index2k>30 BHV primitive divisor ℓ of U_(2k)=U_k Trγ^k must divide fixed A0 and cannot divide q or the Lucas denominator. As before ratio mod a prime of J above ℓ has exact order2k by primitivity; residue degree≤2, so 2k≤ℓ²−1. Thus k bounded by max(15,(P_max(A0)^2−1)/2) depending only c.

If k odd>1, Trγ divides fixed ±A0 by the odd trace polynomial, is nonzero, and takes finitely many integer values. The trace polynomial P_k(Trγ,q^d) with fixed trace and odd k≥3 is nonconstant in q^d (leading ±k Trγ). Therefore q^d finitely many, hence finitely many q,N with this k. Bounded list gives no odd proper k at all for large n uniformly.

If k even, put η=γ^(k/2), Norm q^(N/2), trace T∈Z, and η²=±α. Thus
    T² = 2 q^(N/2) ± A0 .
For q odd, A0=2d0 even, so T=2v and q^(N/2)±d0=2v². Here N=n even, so the squarefree kernel of q^(n/2)±d0 is 2. For q=2, A0=d0 odd, and T²=2^(n/2) ± d0 since 2 q^(N/2)=2^(n/2) when N=n−2 even. Thus squarefree kernel of 2^(n/2)±d0 is 1. The pointwise parity-kernel theorem for these fixed shifts forces n bounded, uniformly q in the odd prime case (q∤d0). Consequently no even index defect is possible for all sufficiently large n uniformly q. Therefore d=N exact. For odd q,c=1 this includes the classical n-divisibility within the actual oriented maximal-order generator; the unit-minus dichotomy in Part II gives more precise finite/limb information for moving q and D>3 without requiring n large.

### 4. Consequences and separation

For fixed c and q coprime c, ordinary genus gives h_J≳ d·2^ω(D) with fixed-factor loss for r and narrow factors (imaginary). Combined with h_J≪√D log(2D) (imaginary regulator trivial) this recovers D≫_c n² 4^ω(D)/log² n uniformly q after usual elementary log inversion. This SCALE was already available via logarithmic forms (so not new quantitative kernel exponent); exact oriented class-order saturation is stronger structural information and prime-to-p ordinary source class for most exterior owners except p|N (for p>n automatically).

A same-base finite menu of negative shifts now has pairwise distinct complementary imaginary fields for all sufficiently large exponent labels, extending the sampled-label separation in the linked negative-shift class-order note. Indeed fix q, assume every shift coprime q. Equal fields J_(n,c) give equal squarefree rD and equal ordinary class order of either q-prime. If square/nonsquare status same, exact formula gives equal exponent. If shifts differ, the actual equations imply for common F and common M=r_i D_i
    M(r_2 B_1²−r_1 B_2²)=r_1 r_2(c_2−c_1).
The RHS fixed nonzero, M→∞ by kernel theorem, impossible. For mixed square c_s vs nonsquare c_t, equality forces n_s−δ=2(n_t−δ), so q^δ F_s=F_t². The common field kernel D_t divides both rows, hence D_t | q^δ c_s−c_t², fixed integer. Nonzero case impossible as D_t→∞. If q=2 then δ2 and both shifts odd, 4c_s−c_t² odd nonzero. If q odd then δ0; zero would imply c_s=c_t², which shares every prime factor of nonsquare r_t>1. But D_s=r_t D_t from common field, whereas gcd(D_s,c_s)=1. Contradiction. Thus all sufficiently large labels separated without subray or small-squarepart assumption. This conclusion is for one fixed base q (or same q when comparing labels), not across different prime bases.

Standard antecedents: the prior exact dyadic unit negative Cohn theorem and its elementary trace proof, classical imaginary class-number divisibility papers for Q√(x²−t^n), especially Chakraborty et al. arXiv:1710.03662 for odd square-shift exponents, and known Lehmer methods. No priority claim on general divisibility. The present proof specifically identifies the oriented prime class at the actual normalized nonsquare-shift field J and removes sampled-exponent restrictions.

No fixed-shift squarefree-infinitude or arbitrary isolated repeated-owner exclusion.

## Part II. Uniform moving-prime refinement for the unit shift

Let q≥3 odd prime, n≥1, q^n−1=D B² with D>3 positive squarefree, K=Q√(−D). The rational q splits in K; let P be the orientation dividing α=1+B√(−D), which is an algebraic integer with trace2 and norm q^n. Its ordinary maximal ideal-class order d divides n. **There is an absolute finite exceptional set of pairs (q,n) outside which**
    d=n, except that d=n/2 if n even and q^(n/2)+1 or q^(n/2)−1 is twice an integer square.
In particular for all sufficiently large n uniformly q in the odd-exponent family with D>3, d=n, and for every fixed odd q, d=n for all sufficiently large n with either parity (and automatically D>3 for large n). The latter gives h_K divisible by n and full actual class-order identity, but the general parity-kernel exponent remains quadratic, not a squarefree-infinitude result. No priority claim; classical imaginary class number divisibility and the prior dyadic exact n−2 theorem are antecedents.

### 1. Exact principal ideal relation and absolute bound on class defect via BHV

Since −D B²≡1 modq and q∤B D, q is split. The ideals (α),(barα) coprime at q as their trace2 is q-unit, so (α)=P^n. Let d=ord[P], k=n/d. Choose integral generator γ of P^d, Norm γ=Z=q^d>1. It is nonrational and trace A=γ+barγ nonzero and q-unit: at the unit orientation of P, γ is a unit and barγ divisible by q. Zero trace would make valuations equal under conjugation, contradiction. Thus gcd(A,Z)=1. As D>3, the only global units of K are ±1, giving
    α=±γ^k,     Tr(γ^k)=±2.

The pair (γ,barγ) is a genuine Lucas pair (algebraic integers, coprime nonzero rational trace and norm, ratio not a root of unity). The last condition also follows directly from unequal q-ideal valuations, irrespective of the imaginary unit classification. Write U_j=(γ^j−barγ^j)/(γ−barγ). By the Bilu–Hanrot–Voutier theorem (*Existence of primitive divisors of Lucas and Lehmer numbers*, J. reine angew. Math. 539 (2001), 75–122, doi:10.1515/crll.2001.080; theorem states every index >30 has a primitive prime divisor), U_(2k) has a primitive divisor if 2k>30. But
    U_(2k)=U_k (γ^k+barγ^k)=±2 U_k .
A primitive divisor cannot divide U_k, so would have to be 2. Yet 2 divides an EARLIER term: U_2=A if A even, or U_3=A²−Z if A odd because Z odd. Thus 2 cannot be primitive at index 2k>30. We obtain the absolute bound k≤15, uniformly in q,n,D. No effective restriction on the actual prime height is assumed.

### 2. Eliminate every class defect with an odd prime factor outside a finite uniform set

Suppose k has a fixed odd prime divisor r≥3, r≤15. Put β=γ^(k/r), T=Tr β nonzero and Z'=Norm β=q^(n/r) odd. As before trace nonzero by unequal q-support valuations. Then Tr(β^r)=±2. The trace recurrence P_0=2, P_1=T, P_j=T P_(j−1)−Z' P_(j−2) gives P_r(T,Z') divisible by T for odd r, so T∈{±1,±2}.

If T odd, the recurrence modulo2 has pattern 0,1,1 repeating (Z' odd), so even Tr(β^r) requires 3|r, hence r=3. But |Tr β³|=|T³−3Z'T|=3Z'−1≥8, contradiction. If T=±2, the polynomial P_r(T,Z') as a polynomial in Z' is nonconstant of degree (r−1)/2, with leading coefficient (−1)^((r−1)/2) r T (standard recurrence or binomial trace formula). Thus each of the finitely many r≤15 and T signs and RHS ±2 gives finitely many positive integer values Z' satisfying this equation. Since Z'=q^(n/r) pure prime power, each such integer fixes the pair q,n/r uniquely; finitely many r gives finitely many pairs (q,n) in this branch. No base fixed assumption. This conclusion concerns actual d and k, not just class-number divisibility.

### 3. Eliminate every defect divisible by 4 outside a finite uniform set

Suppose 4|k, put β=γ^(k/4), T=Tr β, Z'=Norm β=q^(n/4) odd. Then
    P_4(T,Z')=T^4−4T² Z'+2 Z'²=±2.
Parity forces T even, say T=2a nonzero integer. Mod16 the first two terms vanish and 2Z'²≡2, so RHS=+2. Completing the square gives
    (Z'−4a²)²=8a⁴+1.
The affine curve W²=8a⁴+1 is nonsingular genus one on normalization (quartic with four distinct roots in characteristic zero); by classical Siegel finiteness of integral points it has finitely many integer solutions (a,W). Thus Z'=W+4a² bounded over all such solutions. Each positive pure prime power Z'=q^(n/4) again fixes q,n/4, giving only finitely many original pairs, uniformly in q. No classification of the quartic's finite solutions is needed. A standard reference for Siegel is Vojta's Diophantine Approximation and Nevanlinna Theory (https://math.berkeley.edu/~vojta/cime/cime.pdf). This part is ineffective as stated; known explicit quartic solutions could sharpen finite exceptions, but are not assumed here.

Together §§2–3 leave k=1 or2 outside an absolute finite set (indeed any integer k>2 has odd prime factor or is divisible4). BHV bounds the odd prime factors uniformly; the divisible4 argument did not need this bound.

### 4. Exact remaining index-two criterion

If k=2, necessarily n even, β=γ, Norm β=q^(n/2)=Z', and Tr β²=T²−2Z'=±2. Thus T even, T=2v, and Z'±1=2v². This is exactly the stated limb condition.

Conversely suppose n=2a and X=q^a. If X+1=2v², the other limb satisfies (X−1)/2=D u² with integer u>0 because F−1=(X−1)(X+1)=4v²((X−1)/2)=D B². Hence B=2uv and β=v+u√(−D) is integral, Norm β=v²+D u²=X, and β²=1+B√(−D)=α. Thus ideal orientation gives (β)=P^a, so d|a=n/2. If instead X−1=2v², write (X+1)/2=D u², same product and norm, β²=−1+B√(−D)=−barα, so use β's conjugate to orient P; again d|n/2. The two limb conditions cannot both hold for X>1 because they would give positive consecutive squares v² differing by1 (only 0,1). Outside the finite exceptional set k≤2, so either condition forces exact d=n/2.

For fixed q, the parity kernel of q^a±1 tends to infinity at least as ≫_q a²/log²a by the existing pointwise theorem (and the [elementary prime-power Pell proof](prime-unit-shifts-elementary-pell-indices.md)). Thus the kernel D2 limb condition is absent for all large a. D≤3 in the original row is excluded eventually by the same bound. We conclude d=n for every fixed odd q and all large n. For odd n moving q, no k2 possibility, giving d=n outside the finite set among D>3 rows. The class number divisor yields h_K≫ n·2^{ω(D)} outside the finite set for fixed q, via ordinary genus and cyclic subgroup image of size at most2; Dirichlet formula gives D≫ n²4^{ω(D)}/log²(2n) after standard log inversion. This parity-kernel scale was already available from other arguments; the exact ideal-class order is the new structural conclusion.

Nothing here rules out a polynomial-height or arbitrary isolated p² owner of q^n−1. The explicit d|n source order can be inserted into the actual cofactor anti-rank framework, but its prime-to-p property for p>n was already enough for the class transfer.

## Part III. Actual negative-shift local source order and transferred wild tower

The following extends the [cofactor anti-depth theorem](actual-cofactor-anticyclotomic-source-depth.md), [bounded quadratic class transfer](actual-cofactor-small-quadratic-wild-class-transfer.md), [class-module control](actual-cofactor-wild-transfer-class-module-control.md) and [split capacity and norm kernels](actual-cofactor-wild-transfer-split-capacity-and-norm-kernels.md) to these fixed negative shifts. The weaker divisor property of Part I already suffices for the local order.

Fix c=r d0²>0 with r squarefree, q prime coprime c, F=q^n>c and S=F−c=B_s² D positive with D squarefree. For q=2 put λ0=2 and N=n−2 (c odd); for odd q put λ0=1 and N=n. Define imaginary cofactor field
    K=Q(√d), d=−rD,    α=(r d0+B_s√d)/λ0 .
Assume n sufficiently large so D>4 (existing uniform fixed-shift kernel bound) and N>0. Then gcd(r,D)=1, K imaginary with only scalar units ±1; α integral, trace2r d0/λ0, norm r q^N. The exact ideal factorization as in the negative-shift class-order theorem is
    (α)=P_q^N R ,
where P_q is the unique actual oriented prime above split q and R is the product of ramified prime ideals over r, R²=(r). The class order of P_q divides 2N, whether or not its exact eventual order theorem is used.

Fix actual exterior repeated owner prime p≥5, p>n, p∤q c, h=v_p(S)≥2. Write h=2t+δ, δ∈{0,1}, b=1−δ, so v_p(B_s)=t and v_p(√d)=δ/2 (valuation v_p(p)=1; r prime-to-p). The local quadratic type at p is unramified split or inert if δ=0 and ramified if δ=1. The trace and norm of α are p-units: p∤q c λ0.

### 1. Exact local anti-digit and single source class

With local scalar anti-log as in the linked anti-depth theorem,
    L_p(z)=log((z/bar z)^(p²−1))/(2(p²−1)√d),
the actual α ratio is
    α/barα=(1+b0√d)/(1−b0√d),     b0=B_s/(r d0),
hence L_p(α)=b0 + b0³ d/3 + ... . The expansion converges because v_p(b0√d)=h/2≥1>1/(p−1). Every later term has extra valuation at least i h−v_p(2i+1)>0, so v_p(L_p(α))=t exactly.

For order O_(p^a)=Z+p^a O_K, a≥1, its local scalar unit quotient at p has p-primary part p^b Z_p/p^a Z_p under L_p: in the unramified case b=1 (principal anti units have tracezero depth1), in the ramified case b=0 (log anti coordinate divided by √d, minimal valuation 1/2). At split p either coordinate gives the ratio group; at inert/ramified p use local integral basis 1,√d. This is the RING class conductor p^a O_K including ramified p, so in ramified local terms its ideal exponent is 2a, not a. The local p-primary kernel has order p^(a−b); no global p-unit image since units ±1 rational.

In Pic(O_(p^a)) the contracted class of R still has order at most2 because its support r is coprime p, and its square is rational ideal (r) there as well. Thus its p-component zero. Contract the actual α relation:
    N[P_q]_(p) = [αO_K∩O_(p^a)]_(p).
The right side in the local kernel has exact order p^max(0,a−t) by the anti digit above. Because p>n>N, p∤N and multiplication by N an automorphism of every finite p-group. Moreover P_q has ordinary p-class zero (class order divides2N and p odd), so its p-primary order-class component belongs to the local kernel. Consequently for EVERY a,
    ord_p([P_q] in Pic(O_(p^a))) = p^max(0,a−t).
This is a single ACTUAL source prime, valid for arbitrary fixed negative shift including dyadic nonunit odd c. No assumption that p Wieferich to base q: ordinary base-q repeated contacts are included. At every even exact depth-two owner (h=2,t=b=1), the actual oriented q prime generates the ENTIRE local p-primary kernel at every a≥2, independently of ordinary class number of K. At even depth h=2t or odd h=2t+1, a≥t, its exact cyclic index in that kernel is p^(t−b). The β factor R ramified at r does not contribute any competing odd class component.

### 2. Ordinary transfer of this exact source and high-owner class/Iwasawa consequences

Choose auxiliary imaginary quadratic J distinct from K, with matching completion at p and source q nonsplit (preferably ramified), p∤h_J. The bounded-quadratic transfer the linked bounded-quadratic transfer proof applies identically: if p nonsplit, match the ramified or inert local field; if split, match Q_p. For fixed prime q and p→∞, taking J=Q√(−p^δ q r') with squarefree r' coprime pq, prescribed Legendre at p and r'≪√p logp by Pólya–Vinogradov (delete multiples of q), gives |disc J|≪_q p^(δ+1/2) logp, so h_J<p large; q is ramified in J whereas split K. (For q=2 use r' odd.) This is the simultaneous source-ramified construction with menu R=q, now independent of n. It also works for moving q with log q=o(logp) by that prior general proof. If source q too large for this restriction, preceding polynomial-product inert source variants can preserve order under their stated product bounds; no general moving-q claim here.

Write J_a'/J for its p-primary ring class field conductor p^a, cyclic p^(a−b), a>b; E_a=K J'_a degree 4p^(a−b). The full actual K ring class p-extension H_a/K becomes ordinary everywhere-unramified over E_a: distinct generalized-dihedral fields disjoint over Q; local scalar unit Artin kernels match (nontriv unramified/ramified p extension or Q_p split) and local norm kills all relative inertia. At q its J-ramified ideal is conjugation invariant and class p-part zero; hence splits over J'_a/J. The residue degree of every E_a prime above P_q is ONE over K, so its original exact Frobenius element survives in Gal(H_a E_a/E_a) and its ordinary ideal class order is divisible by p^max(0,a−t). This is an actual ordinary p-class source marker even for non-Wieferich owners of negative nonunit shifts. For q splitting in K, the rational smaller-degree transfer may require an auxiliary Dirichlet character to split q; do not assert the no-aux rational cyclotomic shortcut unless q's local Wieferich depth actually ensures it.

For exact h=2 and nonsplit p, if h_(K,p)=h_(T,p)=1 with T third quadratic KJ, the previous exact non-G-module and Iwasawa source control theorems apply verbatim. These class-number conditions hold in the high corridor p>F^(2/7+ε) for fixed base and shift by |disc K|≪_c F/p² and |disc J|≤p^(1/2+o(1)), so |disc T|≪ F p^(−3/2+o(1)) and both class numbers <p. In particular:
- At first conductor layer a=2, entire Cl(E_a)_p is uniserial Z_p[ζ_p]/(π^m0), generated by G orbit of this actual oriented q prime, chosen τ-reflection-fixed. Same exact norm-unit parity criterion and paired reflection classes as prior proof.
- Through all nonsplit layers E_k=K J'_(k+1), coherent actual q source classes generate cyclic Iwasawa module X, with A_k≅X/ν_k X, X/TX=Z_p as before. The auxiliary q-prime is split through tower because ramified in J. Every layer's quotient source remains primitive. The α ideal includes additional fixed ramified-prime factors over r; these have only 2-order in base conductor group, hence no contribution to its odd source class relation. However for an explicit next-layer *ideal norm lift of (α)* as in the linked norm-kernel note, one would need additional splitting/local norm checks for the r-support primes; no such extra ideal generator claim is made here. The abstract source/Iwasawa class control alone follows without them.
- For split p the three-component exact coinvariant formula of linked split-p proof still applies; the actual source may have nonzero rational cyclotomic coordinate for an ordinary base-q owner. Its κ− projection isolates the genuine cofactor source, and the T-source coordinate is zero if q ramified in J.

The same unresolved annihilator and unit norm barriers persist. No implication that original p owner is impossible. This note adds coverage of all fixed negative shifts while retaining the explicit depth/source arithmetic and bounded-degree ordinary transfer, not a new independent arbitrary class-rank lower proof.