# An ordinary-period inventory forces strict singleton square owners

29 December 2026. AI-assisted proof note, independently internally checked. This is an extension of the conditional-survivor sieve, not a squarefree-infinitude theorem.

Fix the hypotheses and terminology of [the conditional survivor-sieve theorem](dyadic-conditional-survivor-sieve-native-cover.md): integer a≥2, fixed c≠0 coprime to a, an actual positive squarefree seed a^n0+c, b=−c/a^n0. Assume here in addition that a and b are multiplicatively independent up to sign, i.e. |a^u b^v|≠1 for every nonzero integer pair (u,v). Equivalently |c| is multiplicatively independent of a. For coprime a,c this holds precisely when |c|>1. The particularly relevant case is a=2, c=3. Exclude coefficient primes and p=2 as finite exceptional primes. An actual ordinary odd square owner p has d=ord_p(a), full square period D=pd, and b∈⟨a mod p⟩.

## 1. Uniform arithmetic inventory of all tame contact orders

Let S consist of all coefficient-free odd primes p for which b∈⟨a mod p⟩, regardless of whether any square hit occurs. For p∈S write d_p=ord_p(a). There are constants depending only on a,b such that, for all Y≥3,

    Σ_{p∈S:d_p≤Y} log p ≪ Y^(3/2),
    #{p∈S:d_p≤Y} ≪ Y^(3/2)/log Y.                 (1)

Indeed take M=ceil(sqrt Y). The (M+1)^2 rational monomials a^i b^j for 0≤i,j≤M lie in the same cyclic group of size d_p≤Y modulo p, so two coincide there. Thus p divides a nonzero numerator of a^u b^v−1 for some pair 0<max(|u|,|v|)≤M. All these rational numbers are nonzero by independence, and each reduced numerator has log absolute value O_{a,b}(M) (a numerator of absolute value 1 contributes nothing). The product of their absolute values is a fixed nonzero integer with logarithm O(M³). Every prime counted in (1) divides this product. To get the count bound, split p≤Y and p>Y: the former number is O(Y/log Y) by Chebyshev, the latter contributes at least log Y per prime to the log inventory. This proves (1), including arbitrarily large p; it does not assume any bound on actual square hits or on p.

Let S_ord be the subset of S on which a is not Wieferich, i.e. a^(p−1) not congruent to 1 mod p². Every such contact has full a-period D_p=pd_p. In fact the contact lifts to a genuine square contact in some exponent class: the reduction of ⟨a mod p²⟩ onto ⟨a mod p⟩ has kernel of size p, hence contains the whole reduction fiber of b. This fact is not needed for the following upper bounds, which also hold for any subset of S_ord.

For X≥3,

    #{p∈S_ord:D_p≤X} ≪ X^(3/5)/log X.              (2)

Split at p=X^(3/5). There are O(X^(3/5)/log X) smaller primes by Chebyshev. Larger p have d_p≤X/p<X^(2/5); apply (1). More generally, for P,Y≥3, the inventory of the union of ordinary contact conditions p≤P OR d_p≤Y has size O(P/log P+Y^(3/2)/log Y). For the set with ord_p(b)≤Z, the corresponding simpler product of reduced numerators b^j−1 for 1≤j≤Z gives log inventory O_b(Z²), hence count O_b(Z²/log Z) by the same split.

These arithmetic upper bounds require no square-owner counting hypothesis at all. They concern actual tame contacts, not arbitrary prime-order labels.

## 2. An arbitrary finite ordinary inventory can be removed by the earlier survivor sieve

The proof of §6 in the linked [conditional survivor-sieve theorem](dyadic-conditional-survivor-sieve-native-cover.md) works with an arbitrary ordinary actual prefix subbank A(N), not just p≤N^β. Precisely, let L=log N, fix 0<θ<1, and let K be the size of an arbitrary selected native actual prefix bank P(N). Suppose

    K≤c_θ (L/log L)^2,
    #A(N)≤N^(1−θ−δ)                              (3)

for a fixed δ>0 and sufficiently small c_θ>0. Then there exists a family of at least N^(1−θ−o(1)) actual rows n≤N avoiding every selected native and every ordinary prime in A(N).

Here is the exact substitution in that proof. Construct the same random CRT anchor H,P_* and native projected prime-power unions. Include only A(N) in the ordinary expectation (4) there; since the summands are nonnegative, the same vanishing uniform upper sum over all ordinary primes applies to the subset without any height bound. The simultaneous good-cost, small native union mass, and small weighted ordinary/composite expectation event is unchanged. Its CRT length R≫N^(1−θ), survivor mass Π=exp(−o(L)), and rounding term E=exp(o(L)) follow verbatim. The residual rounding is (#A(N)+K) E=o(RΠ) by (3). Thus at least (1/2)RΠ rows avoid all the selected owners, as claimed. No actual ordinary period restriction enters either main or error estimate. The finitely many exceptional coefficient primes are already excluded by the base hypotheses and frozen small-prime predecessor construction of the prior theorem.

## 3. Direct strict-singleton pressure and quantitative period threshold

Fix arbitrary 0<ε<1/3 and choose θ>0 sufficiently small, e.g. θ=ε/10. With the same K bound (3), choose A(N) comprising every actual ordinary prefix owner satisfying at least one of

    p≤N^(1−ε),  d_p≤N^(2/3−ε),
    D_p≤N^(5/3−ε), ord_p(b)≤N^(1/2−ε).          (4)

The inventories (1), (2) and the target-order product estimate give total count O(N^(1−3ε/5)/log N), satisfying (3) with fixed positive δ (for example δ=ε/4). We conclude that ≥N^(1−θ−o(1)) genuine rows avoid all selected native owners and all actual ordinary owners in (4). This holds unconditionally as an avoidance statement about these selected banks.

If the family is eventually nonsquarefree and P(N) contains all its native actual prefix owners, each sufficiently late surviving row must have an ordinary square owner p satisfying ALL FOUR strict reverse inequalities in (4). Most importantly

    D_p>N^(5/3−ε)>N.

Thus such a prime hits at most one exponent in the entire original prefix 1≤n≤N, not just the chosen CRT rows. We obtain ≥N^(1−θ−o(1)) DISTINCT actual ordinary square primes that are strict singleton owners in this prefix, each with p>N^(1−ε), tame base order d_p>N^(2/3−ε), tame target order ord_p(b)>N^(1/2−ε), and full square period D_p>N^(5/3−ε).

This is stronger than §6 of the previous note, which gave high p and small-power repetition. Here the exponent-period bound guarantees exactly one occurrence through N, while the owner prime itself need not exceed N. Every such owner's first positive square hit is its sole hit in the prefix.

If the complete native prefix count is o((log N/loglog N)^2) along an unbounded sequence, for every fixed ε>0 the small threshold holds eventually. Letting ε→0 by a diagonal choice of thresholds, we obtain at least N^(1−o(1)) distinct actual ordinary true first-hit singleton owners through N with simultaneous p≥N^(1−o(1)), d_p≥N^(2/3−o(1)), ord_p(b)≥N^(1/2−o(1)), and D_p≥N^(5/3−o(1)).

In particular, a shifted-power family with that small native bank cannot be eventually nonsquarefree if every sufficiently late exponent has a native owner or an ordinary owner of period ≤N^(5/3−ε) when tested through an unbounded sequence of prefixes N. The strict singleton part is the residual branch; ordinary long periods may still cover all required rows. Neither an upper bound on native bank size nor an upper bound ruling out ordinary strict singletons is proved.

For multiplicatively dependent b (e.g. c=±1 under gcd(a,c)=1), the rank-two numerator product is unavailable, and no claim (1)–(4) is made here. Separate factorization/order arguments apply to those shifts.

## 4. Unconditional low-order profile sieve combined with the longer ordinary-period inventory

There is also a version without any native bank cardinality hypothesis. We use the independent [joint low-order profile recurrence theorem](shifted-power-superlog-joint-low-order-profile-recurrence.md), §§4–5, at its audited pin 0cf6c4542dc933dc9d613e8daea84ba9333ba693. Let the fixed data be as above; one may replace the single pair with any fixed finite list of independent pairs (a_i,c_i), each with a squarefree reference at the chosen fixed exponent n0, and require a fixed residue n≡n0 mod M. For a non-squarefree reference the same conclusion preserves the reference's exact low-order valuations and excludes extra ordinary squares outside the reference's finite prime support.

Fix 0<ε<1/3. There exist constants c,C,R0>0, depending only on the fixed data and ε, such that for N sufficiently large and R0≤R≤c(log N)^(4/3)(loglog N)^(2/3), at least

    N exp(−C R^(3/4)/(log R)^(3/2))

actual rows n≤N preserve the reference valuation profile at EVERY prime p with ord_p(a)≤R, including native/Wieferich primes of unrestricted height, and have NO ordinary square owner satisfying any condition (4). Constants absorb a fixed multiplicative fraction. There is NO hypothesis on the number of native owners, selected or otherwise. Consequently every actual native square owner of these rows has tame order >R, and every ordinary square owner has full square period >N^(5/3−ε), thus is a strict singleton through N. A finite reference support is disregarded in the ordinary screen; for a squarefree seed those primes' depth remains at most one because R0 can include all their fixed orders.

Proof: in §5 of the linked low-order profile theorem, the expected weighted ordinary union is <1/4 (uniform sum over ALL possible ordinary compatible primes) for R large. Its ordinary upper count for any actual period v is

    ≤(11/10)(Y/v) P C(v)+O(E),

with full sieve survivors ≥(9/10)Y P−O(E) and E≤exp(O(R^(3/4)/sqrt(log R))). The relative correction C(v) and convergent height tail there need no bound on actual p or d; they apply unchanged to every subset. Include every ordinary prefix square owner satisfying (4), instead of just the small-height or reference-order cutoffs of that theorem. By (1)–(2) and the target inventory, their total count is O(N^(1−3ε/5)/log N). Choosing c small depending on ε makes E≤N^(ε/4), while Y P≥N exp(−O(R^(3/4)/(log R)^(3/2)))=N^(1−o(1)) uniformly throughout the range. Thus total rounding (#bank) E=o(Y P). The same positive fraction of the existing joint sieve survives all these ordinary square owners. This works for a fixed finite menu by the already uniform sum of the finitely many ordinary sector bounds in the cited theorem and the sum of the finitely many count inventories. All finite reference primes are pinned precisely as there; exceptional coefficient primes do not divide shifted values under the coprimality hypotheses.

### Height-adaptive ordinary ranks on these actual survivor rows

One may simultaneously impose stronger height-adaptive floors without changing the claimed number/order-range of retained rows. Let 0<ζ<1/3 be fixed, decrease c in terms of ζ if necessary, and put

    B_N=N^(1−ζ), T_j=(1−ε)2^j log N,
    w_j=1/((j+2)(log(j+2))²), j≥0.

At any p>N^(1−ε), let j be the unique nonnegative band with T_j≤log p<2T_j. In this band screen every ordinary prime with either

    d_p≤(B_N T_j w_j)^(2/3),
    ord_p(b)≤(B_N T_j w_j)^(1/2).                  (5)

Indeed (1) and the corresponding log target inventory show the logarithmic mass of either class ≤O(B_N T_j w_j); each counted prime has log p≥T_j, so there are O(B_N w_j) of them. Summing over all bands (even with no a priori prime-height ceiling) gives total O(B_N), since Σw_j converges. If no primes are present at a threshold <1, the count is zero; otherwise the log inventory proof applies with an absolute adjustment at small thresholds. Add this entire finite actual subbank to (4), lower c so E≤N^(min(ε,ζ)/4), and repeat the same ordinary weighted sum and rounding comparison. The resulting rows satisfy strict reverse inequalities (5) for EVERY ordinary square owner, including all previously surviving arbitrarily large primes. This is the [height-adaptive rank floor](dyadic-height-adaptive-actual-owner-rank-diagonal.md) combined with an actual adaptive sieve interval; unlike that fixed-anchor density argument we do not need any single-occurrence premise to count the eliminated ordinary bank.

Since every actual p²|a^n+c with n≤N has log p≤O(N), j=O(log N) and w_j≫1/[log N (loglog N)²]. It follows, for example, that every ordinary square owner with log p≥N^α, fixed 0<α≤1, on these retained rows satisfies both

    d_p ≥ N^((2/3)(1−ζ+α)−o(1)),
    ord_p(b) ≥ N^((1/2)(1−ζ+α)−o(1)).

One can combine these with the elementary pointwise rank floors d_p≫(log p)² and ord_p(b)≫log p (individual relations in §1), and with the exact dial-in of the tame/wild least labels when d_p> N and p>N described in the cited height-adaptive note. No distribution bound on those labels is claimed.

## 5. A denser survivor regime excludes even p>N and logarithmically longer periods

A different useful parameter choice forces ordinary square owners to lie strictly above the exponent prefix in PRIME HEIGHT, rather than only in period. It also improves the period and rank thresholds logarithmically. Fix 0<ε<1, put

    Z=N (log N)^(1−ε).

### (a) Unconditional profile version

For sufficiently small fixed c>0 and all R0≤R≤c(loglog N)^(4/3)(logloglog N)^(2/3), the conclusion of §4 holds for at least N(log N)^(-o(1)) rows (in fact the more precise N exp(−C R^(3/4)/(log R)^(3/2)) count), with the ordinary screened bank now defined by

    p≤Z, d_p≤Z^(2/3), D_p≤Z^(5/3), or ord_p(b)≤Z^(1/2).          (6)

All four inventories have count O(Z/log Z)=O(N(log N)^(-ε)) by §1. In the low-order profile proof, Y P≥N exp(−O(R^(3/4)/(log R)^(3/2)))=N(log N)^(-o(1)). Its rounding E≤exp(O(R^(3/4)/sqrt(log R)))≤(log N)^(ε/4) by choosing c sufficiently small. The total ordinary rounding is thus O(N(log N)^(-3ε/4))=o(Y P). The weighted ordinary main remains a vanishing tail (or <1/4 for fixed sufficiently large R0), so retain a fixed positive fraction of YP. This repeats the same exact finite sieve, in a smaller R range with a much denser main term.

Consequently on these rows every ordinary square owner has p>Z>N, d_p>Z^(2/3), D_p>Z^(5/3), and target order >Z^(1/2). Every native square owner instead has d_p>R. All these are simultaneous unconditional avoidance statements and require no information about the number of high-order native owners. The count for a fixed R also implies: for each fixed sufficiently large R, there is a fixed c_R>0 and a positive fraction of rows in each sufficiently large exponent prefix satisfying the profile with all ordinary owners satisfying p>c_R N log N, d_p>(c_R N log N)^(2/3), D_p>(c_R N log N)^(5/3), and target order >(c_R N log N)^(1/2). Indeed YP≥c'_R N and E≤C_R fixed, so choose c_R sufficiently small that the O(c_R N) bank rounding is <(1/10)YP, while the weighted main comparison is unchanged. This fixed-R assertion does not claim uniformity in R.

### (b) Complete small-native bank version

Under the hypotheses of §2, instead take L=loglog N, choose 0<θ<ε/4, and assume K≤c_θ (L/log L)^2 selected native primes. Run the earlier conditional survivor-sieve construction with B replaced by log N in the cost event and with the actual ordinary bank (6). Its parameter length R_AP≫N/(log N)^θ, Π=exp(−o(L))=(log N)^(-o(1)), E=exp(o(L))=(log N)^(o(1)). This is precisely the substitution in §2 but with logarithmic, not power, rounding margin:

    (#A(N)+K)E = O(N(log N)^(-ε+o(1))) = o(R_AP Π).

The same main comparison removes every selected native and every ordinary prime in (6) on ≥N(log N)^(-θ-o(1)) actual rows. If the original family is eventually nonsquarefree and all native owners are selected, every sufficiently late retained row therefore needs a distinct strict singleton ordinary owner at p>N(log N)^(1−ε), period D_p>[N(log N)^(1−ε)]^(5/3), and both tame orders greater than their corresponding floors in (6). The stronger small-native hypothesis K=o((loglog N/logloglog N)^2) allows θ→0 diagonally for each fixed ε, yielding that many primes with N(log N)^(-o(1)) count.

The global common-W hypothesis sufficient for this stronger complete-bank condition would be W_{a,c}(X)=o((logloglog X/loglogloglog X)^2), since actual owner height ≤exp(O(N)); it is unproved and stricter than the prior quadratic-logarithmic bound. The unconditional profile version (a) has no such hypothesis but does not exclude high-order native owners.

All claims concern true actual rows in one or finitely many fixed shifted-power sequences. None bounds the remaining ordinary first-hit singleton bank from above, nor proves absence of high-order native owners, nor resolves Erdős #1102.


## 6. Full low-profile screening with only a sparse HIGH-profile native bank

The complete-native cardinality assumption in §§3 and 5(b) can actually be restricted to high base and high target order. This combines the unrestricted low-order profile sieve with the adaptive pair-anchor survivor theorem; no global count is needed for lower-order native owners.

Fix 0<θ,Δ with θ+Δ<1. Let U=U(N)→∞ with U≤N and L=log U. There exist sufficiently small positive constants c_0,c_1,κ depending only on the fixed data, θ and Δ such that the following holds. Put

    R_low = floor(c_0 L^(4/3)(log L)^(2/3)),
    T_low = floor(κ L/loglog L).

Let P_high(N) be any selected finite bank of actual native prefix owners with both d_p>R_low and τ_p=ord_p(b)>T_low. Suppose

    K=#P_high(N) ≤ c_1 (L/log L)^2.

Let A(N) be any finite bank of actual ordinary prefix owners with #A(N)=O(N/U^(θ+Δ)). No other owner count hypothesis is imposed. Then at least

    N/U^(θ+o(1))

actual rows n≤N have all of the following properties:

- Every prime with d_p≤R_low or with τ_p≤T_low has precisely its reference valuation if it divides the squarefree reference, and otherwise has no contact at all (coefficient-free primes, no restriction on the prime height).
- Every selected high-profile native owner in P_high(N) has no square hit.
- Every ordinary owner in A(N) has no square hit.

If either low-order condition is stated at a prime which supports no tame contact, the assertion is automatic; all valuations at the finite reference-prime support are fixed using the predecessor modulus below. The result remains an avoidance theorem for actual selected banks. It is not an upper bound on the residual high-profile native or ordinary bank.

### Proof: augmented anchor and forbidden pairs

Use the [conditional survivor-sieve](dyadic-conditional-survivor-sieve-native-cover.md), §§1–4, with Q=floor(θL), z=floor(γ L/log L) for sufficiently small fixed γ. Write B0=floor(sqrt(R_low)); throughout large L we have B0<z<T_low<Q. Add to its cheap predecessor H_base the prime powers ℓ^floor(log R_low/logℓ) at all ℓ≤B0, along with the fixed reference modulus ord_(p²)(a) for every coefficient-free prime p dividing the reference a^n0+c (and the fixed modulus controlling 2 if needed). These additions cost O(B0)+O(1)=o(L) in log by the Chebyshev prime-count estimate. In fact the reference moduli are already absorbed for large L, but explicit inclusion is harmless. This makes t=n−n0 divisible by every B0-smooth integer d≤R_low and, for any d=rk≤R_low with unique prime factor r>B0, by its cofactor k. The inequality r²>R_low holds for r>B0.

As in the prior random pair theorem, a compatible tame phase s mod d satisfies gcd(d,s)=d/τ. For a prime ℓ|τ let u=v_ℓ(d/τ)<v_ℓ(d), w=s/ℓ^u mod ℓ. An actual contact on a row t must have exact valuation/unit pair (v_ℓ(t), t/ℓ^u mod ℓ)=(u,w). This is true for all tame contacts, not just actual native square owners.

Keep the original forbidden labels: all native prime-power target orders τ≤Q, plus the selected bank high-load labels (projected mass >1/log L at any ℓ^e>Q). The original cost estimates apply with K=#P_high. Add two more finite banks of forbidden labels, which may overlap any original bank:

1. **All tame low-target orders 1<τ≤T_low.** Assign each contact prime to the least prime factor ℓ of τ; forbid its pair at ℓ. This is exactly the least-prime assignment estimate of §6 of [the random valuation-unit anchor](dyadic-random-valuation-unit-crt-native-cover.md) (pin 76bcd017dd9a4a26c5c6750be5edd596fbd0a64f), where the same proof works for all tame contacts because it only uses their residual phase relation and the log-height bound Σ_{p:τ_p=m}log p≪_b m from the numerator of b^m−1. In detail, for composite orders assigned to ℓ≤sqrt(T_low), write τ=ℓ j where all prime factors of j are ≥ℓ and j≥ℓ, j≤T_low/ℓ. The uniform rough-number estimate there gives O(T_low/(ℓ logℓ)) such j. Thus the total log mass of assigned primes is O(T_low²/(ℓ logℓ)). The distinct pair labels at fixed ℓ have at most ℓ−1 per depth, and each distinct label uses one distinct prime of log height ≥(u+1)logℓ. The same triangular sum gives label count O(T_low/logℓ) and normalized skipped-depth cost ≤O(T_low/ℓ) (cost includes logℓ). Sum over these ℓ to get O(T_low loglog T_low). Prime orders τ=ℓ have log mass O(ℓ), giving label count O(ℓ/sqrt(logℓ)) and total cost O(T_low/sqrt(log T_low)). Hence total skipped cost O(κ L)+o(L). Reference order τ=1 has only fixed finite support, already frozen. Mandatorily select every ℓ≤T_low. This increases expected log CRT participation by O(T_low)=o(L), and exactly kills every low-target contact outside the reference support.

2. **Selected large parents of low base orders.** For every coefficient-free tame-supported p with d_p≤R_low, d_p=r k, r>B0 prime, and τ_p=r, forbid its pair (u,w) at r if r≤Q. Here u=0 and w≡s mod r. The total number of distinct labels from this bank at any such r is O_b(r/log r), since every p divides the numerator of b^r−1 and p≥r+1. Its extra total skipped-depth cost is at most O(Σ_{r≤Q}1)=O(Q/log Q)=o(L). Overlap among different forbidden banks only lowers all total label counts. The cost estimate is valid even where the old labels already congest some levels: the number of levels with fewer than (r−1)/2 allowed units is bounded by twice the total forbidden labels divided by r−1, exactly as in the prior pair-anchor proof.

Make the same independent participation choices as the prior survivor sieve (probability 1−ℓ/Q above z through Q), except that all ℓ≤T_low are mandatory instead. At every selected prime choose uniformly among the allowed pairs of the first J=max(1,floor(z/ℓ)) good depths, starting at its augmented H_base valuation. The probability bound for any specified selected pair is still ≤2/[(ℓ−1)J]. Unselected primes retain the base valuation. Construct H, P_* and m_* by the same CRT. All full pair match expectations of the prior proof, including ordinary wild phase factors and multifactor native factors, continue to hold as in the mandatory-selection extension of the earlier random anchor. In particular mandatory selection of extra ℓ≤T_low cannot increase the upper bound for a prime target τ≤Q, since its selected pair is forbidden. For composite directions the per-factor bound uses only J, the pair probability bound, and ℓ when unselected, so it also continues unchanged. The ordinary tame and distinct wild-p match estimates use the same independent selected pairs, with deterministic selection permitted.

The total H logarithmic cost is ≤O(z log z)+O(K log²L/L)+O(κ L)+o(L) (constants depend on fixed data and θ), which is at most θ L/4 for small γ,κ,c_1. Expected log P_*=Q/2+o(L), variance O(Q log Q)=o(L²) as before. Hence the good-cost event HP_*≤U^θ has probability 1−o(1). On it the genuine AP parameter interval in t=H(m_*+P_*j) has length R_AP≫N/U^θ.

### Proof: merge the two kinds of projected prime-direction unions

First retain the projected prime-power target-direction cylinders of the selected high native bank, exactly as in §2 of the earlier survivor-sieve proof. Denote their union densities by s_ℓ^(high). There are at most K constituent cylinders in total. Selected ℓ has density ≤1/log L by construction; unselected ℓ>z has density ≤δ+O(1/logz) if c_1 is chosen small enough that K≤δ z². Their expected total density is O(K/L). This upper bound remains valid with mandatory extra primes: prime directions ≤Q still killed on selection and otherwise have expected density ≤1/Q, while the composite prime-power bound uses only the uniform selected-pair probability and actual projected period.

Now consider **every** low-base-order tame contact prime p with d_p≤R_low. If d_p is B0-smooth, then t≡0 mod d_p, forcing b≡1 mod p, a reference prime; its exact valuation is fixed. Otherwise d_p=r k with unique r>B0 and k B0-smooth, and t is divisible by k. Actual contact forces b^r≡1 mod p. If b≡1 mod p it is again reference; otherwise τ_p=r. If r≤Q is selected, its added forbidden pair excludes contact. If r is unselected (including every r>Q), either r|H and contact is impossible because t≡0 mod d_p, or r∤H P_* and the tame contact on j is exactly one residue modulo r, since the small cofactor phase is already zero and the AP step is invertible modulo r. In the latter case put this single projected class into a new low-order union at r. All such r>z because z<T_low is mandatory. The number of classes at r is O_b(r/log r) by the same numerator product above; their union density s_r^(low)≪_b1/log r. The total number M_low of all such constituent classes is O(R_low^(3/2)/log R_low) by the rank-two inventory (1), since this is a subset of all true tame contact primes d≤R_low, each contributing at most one class.

Uniformly in the anchor realization, the low-order density sum satisfies

    Σ_r s_r^(low) ≪ R_low^(3/4)/(log R_low)^(3/2).

Indeed split at W=R_low^(3/4) sqrt(log R_low). Below W use the per-r density O(1/log r), all r>B0, and prime count O(W/log W); above W divide the total number M_low by W. Both bounds give the displayed estimate. Thus there is a deterministic upper bound O(c_0^(3/4) L/log L) on this extra density sum.

At each prime merge the high-bank prime-power union and low-order union (the latter consists of simple mod-r classes), removing contained/repeated classes. They are again disjoint or nested powers of a common prime and can be represented by disjoint residue classes, at most K+M_low in all. Let s_ℓ be their combined densities. Selected primes have no new low-order classes, so s_ℓ≤1/log L. Unselected primes satisfy s_ℓ≤δ+O(1/logz)<1/4. Hence the relative survivor correction A(v)=∏_{ℓ|v}(1−s_ℓ)^(-1) satisfies the same uniform upper bound v^(C/log L) as in the earlier proof; for v≤L^6 it is bounded by a constant. These constants can be chosen independent of small c_0. The prior expected weighted main calculation for the selected high multifactor bank therefore still gives O(K/z²)+o(1), and for arbitrary ordinary bank A(N) it still gives o(1) uniformly by the very same convergent target-order weighted tail. All probabilities concern true compatible owner phases; the combined low-order unions merely enter through this deterministic correction bound.

Choose a good anchor satisfying these weighted main bounds (native multifactor ≤1/8 and ordinary o(1), by Markov with c_1 sufficiently small), and with Σ s_ℓ^(high)≤C(1+K/L) by Markov. The cost good-event probability and union of these events are exactly as in the earlier conditional survivor proof. Its combined density sum now obeys

    S=Σ s_ℓ ≪ 1+K/L+c_0^(3/4) L/log L.

Thus Π=∏(1−s_ℓ)≥exp(−2S)=exp(−o(L)).

### Proof: finite survivor transfer and conclusion

The merged prime-local cylinder unions admit exactly the same finite Bonferroni count and residual-owner comparison as §4 of the earlier survivor-sieve theorem. All intersections at distinct primes are disjoint unions of CRT classes, with no small-modulus assumption. The cutoff O(1+S+log L) gives relative main-tail error o(1) and rounding

    E ≤ exp(O((1+S+log L) log(K+M_low+1)))
      ≤ exp(O(c_0^(3/4)L)+o(L)),

because K=O(L²/log²L) and M_low=O(L²) for the chosen scale (if the combined union is empty, E=O(1)). Here the earlier o(L) term arises from the high-bank density bound K/L=O(L/log²L); the new low-order term is kept separate. The implied constants are fixed independently of sufficiently small c_0. Choose c_0 sufficiently small in terms of Δ so E≤U^(Δ/2) for sufficiently large L. Then E=o(R_APΠ) since U≤N and θ+Δ<1. Consequently the actual CRT survivor count is (1+o(1))R_APΠ. For every remaining ordinary or selected multifactor owner of actual parameter period v, ignoring sieve primes dividing v and repeating the same upper Bonferroni count gives surviving hits at most (1+o(1))(R_AP/v)Π A(v)+O(E), uniformly even when v>R_AP. All low-profile tame owners and high-bank prime-power square owners are already absent by the pair choices or merged sieve.

Sum the residual-owner count over the selected high multifactor bank and the arbitrary ordinary bank A(N). Its main term ≤(1/8+o(1))R_APΠ, while total rounding

    O((K+#A(N)) E) = o(R_AP Π),

because #A(N)=O(N/U^(θ+Δ)), K=O(L²), E≤U^(Δ/2), Π=U^(-o(1)), and R_AP≫N/U^θ. This leaves a fixed positive fraction of R_APΠ, proving all claims. In particular the proof never counts the low-order native bank in the final rounding; it eliminated their entire projected parent unions first.

### Consequences for the actual residual owner dichotomy

For U=N and any fixed 0<ε<1/3 choose θ,Δ>0 with θ+Δ<3ε/5 as in §3, and take A(N) to be (4) (optionally also the adaptive floors (5), shrinking θ+Δ below ζ). The required ordinary inventory bound holds. Thus ≥N^(1−θ−o(1)) rows preserve both low-order profiles, avoid the selected high-profile native bank, and force any ordinary square owner to have D_p>N^(5/3−ε) and the other floors of (4). If every late row is nonsquarefree and the selected bank includes all actual native owners with d>R_low AND τ>T_low, each such survivor instead needs a distinct strict singleton ordinary first hit. The small cardinality condition is now imposed only on this HIGH-profile native bank, with no restriction whatsoever on all lower-order native owners.

For U=log N and θ+Δ<ε, choose A(N) from (6), with #A(N)=O(N/(log N)^ε). The same conclusion yields ≥N/(log N)^(θ+o(1)) rows, every surviving ordinary owner at p>N(log N)^(1−ε) and period above the corresponding threshold (6). The low-order base cutoff R_low and target cutoff T_low now grow with L=loglog N, and the selected high-profile native count bound is c_1(L/log L)^2. In both regimes the high-profile bank may instead be a proper subset, in which case a late nonsquarefree survivor can have an unselected native owner only with BOTH d>R_low and τ>T_low. No claim is made that the remaining first-hit or high-profile native counts are sparse; fixed-shift squarefree infinitude remains open.
