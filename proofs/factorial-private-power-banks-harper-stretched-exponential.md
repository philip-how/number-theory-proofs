# Stretched-exponential independent residue banks via friable Bombieri–Vinogradov

Standalone extension to the [pointwise private-bank theorem](factorial-pointwise-private-power-banks-without-abc.md). That note gives joint (2−o(1))T labels with private coordinates in the entire label bank up to cap exp((1−η)log n loglog n/logloglog n). Here the rank itself reaches exp(const·n^δ) at sufficiently high actual owners, at the expense that chosen valuation coordinates are private only inside the selected subbank. No abc or GRH. This is a structural actual-owner result, not squarefree infinitude.

## 1. Parameters and statement

Fix c≠0 and a finite nonempty prime menu L, with m=#L and d*=max_(ℓ∈L)(ℓ−1). Let K_H denote the absolute smoothness exponent in Harper's Theorem 1 (see §4). Choose a fixed δ>0 sufficiently small that
  τ=δ/(1−2δ)<min(1/6, 1/(2K_H), 1/(16 m d*²+2)).
Set y=n^(1−2δ), H1=exp(n^δ), and b=4m d*. For every sufficiently large n and every actual exterior square owner P=p² (p>n, P|n!+c) with log(n!/P)>K n for a sufficiently large constant depending only on c and L, construct adaptive B|C=n!/|c| as below with x=P/B comparable to min(P,H1) (x=P if P≤H1, H1/2<x≤H1 otherwise). Use y-smooth integer labels t∈[5x/4,7x/4] and actual normalized canonical members v_t,w_t as in the parent note. There is a joint subbank of rank at least
   x^(1/3−τ−o(1))
modulo every integer exponent r≥2 supported on L, simultaneously. The o(1) is uniform over actual p in the stated adequate-cofactor range, with parameters fixed. In particular for P≥H1 the rank is exp((1/3−τ−o(1)) n^δ). For polynomial P the previous full-rank theorem remains stronger. No private-prime assertion is made modulo all carry classes in this larger-cap extension.

## 2. Adaptive reserve and fixed-row occupancy unchanged

Use the balanced remaining-divisor construction of the parent theorem with H1 in place of H*, and y=n^(1−2δ). Reserve in normalized C' = C/B at q≤y at least 2 floor(log(2H1)/log q)+3 occurrences, and at all other q≤n one occurrence. The available factorial valuations for q≤y are ≥ n^(2δ)−O_c(1), whereas the required reserve is O(n^δ); the total reserved mass is O(n)+O(π(y)log H1)=O(n), with the latter summand O(n^(1−δ)/log n)=o(n). Preserve full valuations at the fixed primes dividing 2M, where M is the product of odd ℓ in L, except O_L(log n) adjustment powers of 2. The target remaining height log(C/P)+log H1 when P>H1 is attainable within factor two by balancing retained log mass proportionally across reduced odd classes modulo M, overshooting with available occurrences by O_L(log n) then removing 2-adjustment powers. Exactly the same capacity and PNT argument of the parent note works: mandatory mass O(n), target height >K n; if P≤H1 take B=1.

Write H=log C', F_t=C'/t, s=sgn(c), U=(C+s)/P, and
  v_t=U−F_t, w_t=2F_t−U.
They are positive, n-rough, of size ≍C'/x, and obey
  P v_t=F_t(Bt−P)+s,   P w_t=F_t(2P−Bt)−s.
The reserve yields the common-twist local ℓ-class property at all q≤n, and the fixed-row occupancy proofs of the parent apply without change. For each side and fixed positive ℓ-core D, at most one label has core D when ℓ odd, by unique-root valuations on q not≡1 modℓ whose retained mass >H/ℓ by the balance and adequate height. At most O(log n) labels have the same squarefree core when ℓ=2: normalized sign-vector agreement bound has weight loss O(π(y)log x)=o(n), dominant 2-coordinate mass ≍n/H, and gives O(H/n)≤O(log n) labels by Gram eigenvalue comparison. These bounds are uniform; label denominator losses log x=O(n^δ)=o(n) and 2 valuation n+O_L,c(log n).

## 3. Small-core inventory with larger thresholds

Let the small-core threshold be D≤x^b, not the log² threshold of the parent. For fixed ℓ∈L put d=ℓ−1, K_ℓ=Qζ_ℓ (K₂=Q). Distinct ℓ-cores give distinct Kummer characters, finite conductor norm ≤Q_c=O_ℓ(x^(d b)). Every such candidate on a fixed side agrees with the common character of ±s/P on all unramified prime ideals of norm≤y, by the local power-unit property. Keep the common conjugate-character coefficient twist in the established finite-character large sieve.

A simpler large test set now suffices. Use all principal prime ideals in (y/2,y], numbering R_y≫_ℓ y/log y by fixed-field prime ideal PNT. Take products of k distinct such ideals, where k=ceil(log(Q_c²)/(log(y/2)))+1. Thus (y/2)^k>Q_c², and k≪n^δ/log n≪R_y since δ<1−2δ. The products are distinct principal ideals by unique factorization, all norm≤y^k. Select one balanced generator per ideal in an integral basis box of side O_K(y^(k/d)). The generator count T0=binom(R_y,k). Twist every generator coefficient by the conjugate of the common character of its ideal. Then every candidate character sum equals T0 exactly. The parent large-sieve inequality and bounded lift multiplicity show
  #distinct small D ≪_ℓ y^k / binom(R_y,k).
Since binom(R_y,k)≥(R_y/k)^k, its logarithm is at most
  k(log k+O(loglog y)) + O(1)
  ≤ (2 d b τ+o(1)) log x.
Indeed log x≤n^δ, log y=(1−2δ)log n, k=2 d b log x/log y+O(1+log x/(log y)^2), and log k≤δ log n+O(1). The ceiling error times log k is o(log x) uniformly for log x≥2log n, because log k=O(log(2+log x/log n)). Thus the total number of labels per side with ℓ-core ≤x^b is ≤x^(2 d b τ+o(1)), including the O(log n) parity occupancy factor.

By our choice b=4m d* and τ<1/(16m d*²+2), we have 2 d b τ ≤8m d*² τ < (1−τ)/2 for every ℓ. This is strictly below the smooth inventory exponent 1−τ in §4. Hence only o(T) labels per side are small-core. Every other label has log rad(ℓ-core)> (b/d)log x ≥(b/d*)log x.

## 4. Smooth counts and Harper's precise max-residue input

The primary references are Hildebrand–Tenenbaum, *Integers without large prime factors*, survey Corollary 1.3, formula (1.14), saddle-point estimate (1.26), Corollary 1.7 (1.27), https://jtnb.centre-mersenne.org/item/10.5802/jtnb.101.pdf ; and A. J. Harper, *Bombieri–Vinogradov and Barban–Davenport–Halberstam type theorems for smooth numbers*, Theorem 1, https://arxiv.org/pdf/1208.5992 .

Since x≤exp(n^δ), y=n^(1−2δ)≥(log x)^(1/τ). The smooth lower bound is Ψ(x,y)≥x^(1−τ−o(1)) uniformly as x≥n² grows (by monotonicity and (1.14), or Corollary 1.3 since u≤y^(1−ε) with fixed margin). The central label count T is comparable to Ψ(x,y) uniformly. For bounded u=log x/log y use the compact Dickman asymptotic, and for u→∞ use Corollary 1.7 at the two fixed-ratio endpoints 5x/4 and 7x/4: the saddle α(x,y)=log(1+y/log x)/log y·(1+o(1))≥1−τ−o(1)>0, so their difference is ≍Ψ(x,y). In particular T≥x^(1−τ−o(1)).

Harper Theorem 1 states, for absolute constants c_H,K_H>0, log^(K_H) z≤y≤z and 1≤W≤sqrt(Ψ(z,y)), that for every fixed A>0
  Σ_(q≤W) max_(a,q)=1 |Ψ(z,y;q,a)−Ψ_q(z,y)/φ(q)|
  ≪_A Ψ(z,y)[ exp(−c_H u_z/log²(u_z+1))/(log z)^A + y^(−c_H)]
       + sqrt(Ψ(z,y)) W (log z)^(7/2),
where u_z=log z/log y. The log-power version has ineffective constants but is unconditional; no uniform effectiveness required here. Apply it separately at z=5x/4 and 7x/4 (adjust integer endpoints harmlessly), W=x^(1/3). Our τ<1/6 and lower Ψ bound give W≤sqrt Ψ with fixed power slack; y≥(log z)^(K_H) follows from τ<1/(2K_H), and y≤z since x≥n². The sum of absolute errors is o(T) taking A≥2, by T≍Ψ at each endpoint and polynomial y, and remains o(T log x) after weighting each modulus by log q≤log x. Noncoprime concern does not arise: we use only exterior prime q>n>y, so all smooth labels are q-units and Ψ_q=Ψ. If the actual residue condition would prescribe t=0 mod q or no solution, it contributes zero.

For either side a_t, the condition q|a_t for q>n is at most one nonzero residue class of t modq:
  t v_t=tU−C',  t w_t=2C'−tU.
If q|U there are no labels; otherwise C' is q-unit, q>2, and the residue is nonzero. Apply Harper with these arbitrary prime-dependent residues (max over a is essential and explicitly supplied by the theorem). Then
  Σ_(n<q≤W) log q · #{smooth labels t : q|a_t}
  ≤ T Σ_(n<q≤W) log q/(q−1) + o(T log x)
  ≤ (1/3+o(1)) T log x
by Mertens, with empty range if W≤n. This is the sharpened mass estimate; previous banks used all integer label positions and lost the smooth density.

For each ℓ and side, a large-core member lacking a prime q>W with ℓ∤v_q(a_t) spends ≥(b/d*) log x of this small-prime mass since the residue is n-rough. At most (d*/(3b)+o(1))T≤(1/(12m)+o(1))T labels per side fail. Taking the finite union across ℓ and adding the o(T) small-core labels leaves ≥T joint members (in fact ≥(11/6−o(1))T) each with a chosen exterior q_a,ℓ>W whose valuation is prime to ℓ.

## 5. Conflict graph and rank

Each chosen q>W also exceeds n, since all residues n-rough. If it divides another member of the joint bank, the two congruence formulas above show at most one residue class of label t per side; hence it divides at most O(x/q+1)≤O(x/W+1) members of the whole joint bank. On candidate members draw a directed edge from a to b≠a if one of the m chosen primes of a divides b. Outdegree O_m(x/W+1). Forget orientation; total edges at most number of vertices times this bound. The standard independent-set bound (Turán or random-order deletion) gives a subbank of size ≫_L T/(x/W+1) ≫ T W/x. Within it every selected q_a,ℓ is private, and its valuation on its own member is prime to ℓ. Thus exactly as in the parent theorem all coefficients in any rational rth-power relation must be divisible by every full ℓ-primary factor of r. This yields the direct product rank at least
  T W/x ≥ x^(1−τ−o(1)+1/3−1)=x^(1/3−τ−o(1)).
For P≥H1 this is exp((1/3−τ−o(1))n^δ).

The selected primes are private only inside this subbank; a chosen prime may occur in a genuine carry or in an unselected residue, so no stronger carry-modulo or full-bank privacy claim is made.

## Scope

All labels and carry identities derive from the actual quotient at one fixed n,p. The only new external analytic input over the audited parent bank is Harper's explicit maximal-residue friable BV theorem, with the above primary citation and parameter check. This extends the pointwise unconditional rank to a stretched-exponential scale at high adequate-cofactor owner heights, not using any assertion of squarefree values or a moving-target heuristic. It remains compatible with an isolated exterior p² owner existing on every sufficiently large row.
