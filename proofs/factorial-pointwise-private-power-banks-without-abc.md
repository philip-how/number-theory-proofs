# Pointwise superpolynomial private power-class banks at actual factorial square owners, without abc

31 December 2026. This strengthens the published unconditional near-linear parity bank ([earlier squareclass bank](factorial-actual-residue-unconditional-squareclass-banks.md)) to full polynomial-height rank, both canonical sides jointly, every fixed prime-power menu, and a superpolynomial adaptive rank at adequate-cofactor owner heights. It uses the classical principal-bin Kummer large sieve from [the moving odd-power count](factorial-moving-odd-power-dyadic-count.md), but with a common *twisted* test sum, and a fixed-row local agreement Gram argument. It uses no abc or GRH. This is an actual-owner structural theorem, not an owner exclusion.

## Statement

Fix signed c≠0, a finite set L of rational prime exponents, and 0<η<1. For all sufficiently large n let p>n be a genuine exterior square owner, P=p² dividing N+c, N=n!, C=N/|c|, s=sgn(c), U=(C+s)/P integral. Put
  H*=exp((1−η) log n·loglog n/logloglog n), y=n/(log n)^3.
There is a sufficiently large K depending only on c,L such that if log(N/P)>K n, one can choose a divisor B of C, with L0=P/B comparable to min(P,H*) (B=1 if P≤H*, else H*/2<L0≤H*), and all y-smooth integer labels t∈[5L0/4,7L0/4]. Write C'=C/B, F_t=C'/t. This gives T=(L0/2)(ρ(log L0/log y)+o(ρ(log L0/log y))) labels, where uniform ρ≥(log n)^(−1+η+o(1)), and positive genuine normalized canonical residue and complement
   v_t=U−F_t,   w_t=2F_t−U.
After deleting o(T) members of the joint 2T bank (and equivalently deleting o(T) whole labels if desired), every surviving member a has, for every ℓ∈L, a rational prime q>3L0 not dividing any other member of the whole bank and with ℓ∤v_q(a). The prime q may depend on a,ℓ. Consequently the joint surviving classes generate a direct product of 2T−o(T) cyclic groups of order r modulo rational rth powers, simultaneously for every integer r≥2 whose prime factors belong to L (arbitrarily high powers of these fixed primes).

In particular at every polynomial owner height p≤n^A one obtains pointwise joint rank Θ_A(p²) modulo every such r, rather than previous pointwise full parity rank only near A≤9/8. At P≥H* the adaptive rank is superpolynomial H* (log n)^(−1+η+o(1)). For P≤H*, private valuations vanish on all actual carry primes; more generally this holds after deleting o(T) members whenever log P=o((log n)^2/loglog n). For arbitrarily high P outside this carry range, independence modulo all carries is not asserted.

## 1. Actual quotient construction and balanced remaining divisor

For any B as below, C'=C/B, L0=P/B, take the smooth central labels. Reserve 2 floor(log(2H*)/log q)+3 occurrences at q≤y, and one occurrence at y<q≤n, in the normalized C'. These allocations are possible since v_q(C)≥(log n)^3−O_c(1) at q≤y, the label bound is much smaller, and primes q>y are outside the fixed support of c for large n. Retaining at least three after label division is only required at primes in the fixed exponent menu, all eventually ≤y; elsewhere one is enough. Total reserve log mass O(n)+O(π(y)log H*)=O(n). Also preserve all valuations at the fixed primes of 2M, apart from at most O_M(log n) adjustment powers of 2, where M is the product of odd primes in L, with M=1 if none.

If P≤H*, take B=1. Otherwise set Htar=log(C/P)+log H*. Choose a retained divisor C' of C with log C' in (Htar−log 2,Htar]. The construction can additionally balance log mass of retained factorial prime occurrences among reduced residue classes modulo M. Start with all occurrences at primes dividing 2M (log mass O_M(n)), and reserve the above mandatory occurrences at other primes. For each reduced residue class a modulo M, let W_a be the full available log mass in C at odd primes q coprime to M in that class (the word available here includes the mandatory occurrences). By fixed-modulus PNT and Legendre's formula,
   W_a=(1/φ(M)+o(1)) n log n
uniformly in these finitely many classes. Write W=Σ W_a. Allocate the residual target H'=Htar−(full fixed-prime log mass) across these classes as r_a=H' W_a/W. Since P>H*, Htar<log C and so 0<H'<W. Also Htar>K n−O_c(1), hence every r_a exceeds the mandatory mass in its class if K is sufficiently large. Starting from the mandatory factors, multiply available prime occurrences in that class until first reaching/exceeding r_a; the overshoot is at most log n, and capacity permits reaching r_a. The combined retained divisor has log mass ≥Htar with total overshoot O_M(log n). Remove enough occurrences of 2 to bring it into (Htar−log 2,Htar], preserving all mandatory reserves and v₂(C')=n+O_{M,c}(log n). Removing 2 does not alter the odd class masses.

This gives B=C/C' positive divisor of C, and L0=P C'/C∈(H*/2,H*]. For B=1 the same class-balance asymptotics hold directly. Write H=log C'. For each odd ℓ∈L, the weighted factorial mass retained on q≠ℓ, q not≡1 modℓ satisfies
   Σ_(q≠ℓ, q not≡1 modℓ) v_q(C') log q
   ≥ ((ℓ−2)/(ℓ−1)+o(1)) H − O_{c,L}(n).
Indeed among reduced classes modulo M exactly fraction (ℓ−2)/(ℓ−1) have the required condition; the fixed-prime portion has mass O(n), and class allocations are proportional up to O(log n). The same estimate for B=1 follows from PNT. Choose K sufficiently large so this exceeds (1/ℓ+δ_ℓ)H for some fixed δ_ℓ>0, simultaneously for all odd ℓ in the menu. Also H≤log C∼n log n, H≫_K n.

All central y-smooth labels have t|C' by reserve, and F_t=C'/t divisible by every small prime q≤n (depth three at primes in the menu). Since U=C'/L0+s/P, large cofactor height ensures F_t<U<2F_t. Thus v_t=U−F_t is precisely the positive normalized canonical residue of the true quotient (N+c)/P at divisor N/(Bt); w_t is its complement. They obey
   Pv_t=F_t(Bt−P)+s,   Pw_t=F_t(2P−Bt)−s,
are n-rough positive integers, and are both ≍C'/L0, uniformly. The real carries k_t=Bt−P, l_t=2P−Bt are positive <P.

Uniform smooth-number asymptotics in this range give T=(1+o(1))(L0/2)ρ(u), u=log L0/log y. Since 2+o(1)≤u≤(1−η+o(1))loglog n/logloglog n, the de Bruijn estimate gives ρ(u)≥(log n)^(−1+η+o(1)). Uniformity for bounded u follows by compact continuity; for growing u subtract the two fixed-ratio endpoint counts, whose Dickman ratios tend to one since their arguments differ O(1/log y), and use the usual uniform logarithmic derivative bound. These are the same classical smooth-number inputs already used in the published banks.

## 2. Twisted small-core inventory (pointwise, for either side)

Fix ℓ∈L prime, d=ℓ−1, K_ℓ=Q(ζ_ℓ) (K₂=Q). Choose a small fixed b>0 with b<1/d, and set Q=exp(b(log n)^2/loglog n). For either fixed side a_t=v_t or a_t=w_t let D_t be its positive ℓ-power-free representative and a_t=D_t z_t^ℓ.

For q≤n and q≠ℓ, a_t/(±s/P) belongs to 1+qZ_q from the true carry equations, hence is an ℓth power in Q_q by Hensel; the sign is plus for v, minus for w. At q=ℓ reserved depth three suffices as well. Thus over every prime ideal of K_ℓ above rational q≤n, q≠ℓ, the local Kummer class of D_t agrees with the common rational twist a0=±s/P. Both are q-units, so their Kummer extensions are unramified there, with identical Frobenius character values. No conductor bound on a0 is needed.

Distinct positive ℓ-cores D≤Q give distinct Artin Kummer characters over K_ℓ: rational ℓ-classes inject by norm since gcd(d,ℓ)=1. The case ℓ=2 gives the usual real quadratic characters, conductor ≤4D. For odd ℓ, tame conductor divides rad(D)O_K outside ℓ, and at ℓ a bounded factor suffices by the fixed local degree (or the standard Kummer local conductor bound). Hence finite conductor norm ≤Q_c=O_ℓ(Q^d). All infinite places are complex for odd ℓ; for ℓ=2 the positive D characters are even.

Use the established multidimensional finite-character large sieve of factorial-moving-odd-power-dyadic-count.md: for coefficients on integral-basis box of side O(Hbox) in fixed K_ℓ, sum of squared primitive character sums of conductor norm ≤Q_c is ≪_ℓ(Hbox^d+Q_c²)Σ|coefficients|². Principal residue characters of primitive ray characters have same conductor, and at most class number many lifts. This is the same additive trace-frequency separation proof as there.

Here is the common twisted support, with sizes included. Put L=log n and δ=(log L)^(-1/2). Use integer bins (e^(j−1),e^j] with (1−δ)log y≤j−1<j≤log y, numbering R∼δ log y. The fixed-field prime ideal theorem in the principal class gives ≫_ℓ e^j/log y principal prime ideals in each bin. Let j0 be the smallest bin label, k=ceil((2log Q_c+1)/j0)=(2db+o(1))L/log L=o(R). Among k-subsets of bins, at least binom(R,k)/(kR+1) have the same label sum S. Choose one principal prime ideal in each selected bin and multiply. Unique ideal factorization gives distinct smooth principal ideals of norm at most e^S. Choose one balanced generator per ideal using the logarithmic unit fundamental region; all lie in a coefficient box of side O_ℓ(e^(S/d)). Their count T0 satisfies
   T0 ≥ e^S (c_ℓ R/(k log y))^k/(kR+1).
Also S≥k j0>2log Q_c. Every prime ideal factor has norm≤y and rational underlying prime ≤y; for sufficiently large n no bin includes a prime over fixed ℓ. For each generator α use coefficient conjugate of the common twist character χ_{a0}((α)), of modulus one. Every candidate χ_D then gives exactly T0 in its character sum, because every component prime ideal has identical character value for D and a0. This is the key twist allowing D small even when P itself is enormous. Large sieve plus bounded lift multiplicity yields at most O_ℓ(e^S/T0) distinct D among this side's labels. Its logarithm is
   ≤ k(log k+log(1/δ)+O_ℓ(1))+O(log(kR))=(2db+o(1))log n.
Thus #distinct small cores ≤n^(2db+o(1)). No assumption about the distribution of actual labels or their kernel values is made; the packing is uniform in the common twist.

## 3. Multiplicity per core at the same actual row

For fixed side, two distinct labels satisfy
   v_t−v_u=C'(t−u)/(tu),    w_t−w_u=−2C'(t−u)/(tu).
In particular their values and positive roots z_t are distinct if they have the same D.

For odd ℓ and common D, at q≠ℓ, q not≡1 modℓ, the roots z_t,z_u are q-units, since the residues are n-rough. The map x→x^ℓ modulo q is bijective with simple roots, so the high valuation of D(z_t^ℓ−z_u^ℓ) forces
   v_q(z_t−z_u)≥v_q(C')−v_q(t)−v_q(u)
whenever the right side is positive (D is q-unit). The factor 2 for the w-side only helps. Sum these divisibility weights over the retained unique-root primes. Section 1 gives > (1/ℓ+δ_ℓ)H−O(log L0), whereas log|z_t−z_u|≤H/ℓ+O(1) from a_t≍C'/L0. Since log L0=o(n), contradiction. Thus at most one label per D for each side at this actual row.

For ℓ=2, define e_q=v_q(C')−2 floor(log(2L0)/log q) for q≤y, e_q=v_q(C') for y<q≤n, and subtract one at q=2. These are nonnegative by reserve when P≥H* and also when B=1 by factorial valuations; e₂≥2. Their total W0=Σ e_q log q equals H−o(n), because π(y)log L0=o(n). Further e₂ log2∼n log2. For all labels with common squarefree D, choose one reference positive root z0. Every root z_t is a q-unit and z_t²≡z0² modulo q^(e_q) at odd q; at q=2 the congruence actually holds to e₂+1. Thus z_t≡ε_(t,q) z0 modulo q^(e_q) with uniquely defined sign ε at odd q and at 2 (when e₂≥2, the extra bit gives one of the two signs modulo 2^e₂). Pairwise same signs imply q^e_q divides z_t−z_u, opposite signs imply q^e_q divides z_t+z_u. Normalize sign vectors with squared weights e_q logq/W0. Both agreeing and disagreeing total weights before normalization are ≤H/2+O(1) by the archimedean product bound (all z positive, roots distinct). Hence each pair's absolute inner product ≤(H−W0+O(1))/W0=o(n/H). At q=2 the squared coordinate weight is ≍n/H. For J labels with a common D, the Gram matrix has largest eigenvalue at least J times the coordinate weight at 2 by its rank-one positive semidefinite contribution, and at most 1+(J−1)o(n/H) by row sums. Thus J=O(H/n)=O(log n) uniformly. This is a fixed-row agreement argument, not a density-one moving-shift statement.

Combining with §2, for each ℓ and each side at most n^(2db+o(1)) (including the O(log n) parity factor) labels have core ≤Q. Since b<1/d and T≥n²(log n)^(−1+η+o(1)), these are o(T). Therefore outside o(T) labels, each ℓ-core has log radical at least (b/(ℓ−1))(log n)^2/loglog n.

## 4. Private coordinates, joint bank, carry separation

For each exterior q>n, a label divides a residue precisely by one congruence class of t modulo q on each side:
   t v_t=tU−C',    t w_t=2C'−tU.
If q|U neither is possible (q>n large, q∤2C'); otherwise one class each. Summed over all integer label positions in the central interval, the logarithmic prime-factor mass from n<q≤3L0 across both sides is
   ≪ Σ_(n<q≤3L0) log q (L0/q+1) = O(L0 log L0).
For a fixed ℓ, a large-core member without any prime q>3L0 of valuation not divisible by ℓ spends at least (b/(ℓ−1))(log n)^2/loglog n of that mass. The number of such exceptions is o(T), since
   (L0 log L0)/(T (log n)^2/loglog n)
   ≪ (loglog n)^2 /[(log n)^(η+o(1)) logloglog n] →0
using the uniform Dickman lower bound and H* definition.

Each q>3L0 dividing one surviving member is private across the full joint bank. Within a side this follows from the difference identities and |t−u|<L0. Across sides, if q|v_t,w_u then tU≡C' and uU≡2C', forcing q|(u−2t). But u−2t≠0 on the central interval and |u−2t|<3L0. Thus no other member shares q, even before deletion. Taking the union of exceptions over finitely many ℓ leaves 2T−o(T) members. For each ℓ in r, any multiplicative relation giving an rth power forces each coefficient divisible by the full ℓ-power dividing r, by its private valuation prime to ℓ. Different prime coordinates for different ℓ are allowed. This proves the claimed simultaneous direct product rank.

If P≤H*, all actual carries have absolute value<P=L0, so none of these private primes occurs in any carry. More generally if log P=o((log n)^2/loglog n), the union of carry prime supports has log weight ≤2T log P=o(T log Q). Each q>3L0 can divide at most one bank member, so adding this union to the small-prime mass budget still removes only o(T) members. The surviving private coordinates then vanish on every carry, proving independence modulo their entire generated subgroup.

One may also replace v_t,w_t by their signed/normalized classes P v_t/s and P w_t/(−s), locally ℓth powers at all q≤n by the true carry equations. Excluding at most one bank member with p as a private prime (if p>3L0), the same private coordinates are unaffected by this normalization. This strengthens the interpretation as many locally trivial global classes but does not bound the existence of the underlying actual owner.

## Overlap and scope

Published factorial-actual-residue-unconditional-squareclass-banks.md gives pointwise rank ≫p² only under a near-linear condition (e.g. p≤n^(9/8)), one selected imaginary side, and parity-power menu; its adequacy extension caps at n^(9/4). The stronger pointwise all-height/full-bank theorem in factorial-actual-residue-private-large-power-classes.md uses checked abc. Here the common-twist Kummer inventory and fixed-row occupancy arguments instead give full joint rank at every fixed polynomial height and superpolynomial adaptive rank for each adequate-cofactor owner, unconditional. No conclusion is claimed for arbitrary owner with log(N/P)≤K n, and none of the rank statements prevents an owner. This is a material scoped actual-cofactor advance, not a solution to #1102.