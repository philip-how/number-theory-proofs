# A conditional-survivor sieve eliminates prime-power native directions and forces quadratic-logarithmic bank growth

29 December 2026. AI-assisted proof note, independently internally checked. This strengthens the [random valuation-unit CRT anchor](dyadic-random-valuation-unit-crt-native-cover.md) by sieving entire families of prime-power-direction owners after the adaptive anchor, instead of bounding their union by summed individual densities. The pure recurrent-cover consequence rules out every near-linear native bank of the preceding heavy-group theorem. There is still no control of arbitrary first-hit singleton owners and no fixed-shift squarefree-infinitude theorem.

## Statement

Fix integer a≥2, c≠0, gcd(a,c)=1, an actual positive squarefree value a^n0+c with n0≥1, and b=−c/a^n0, so b≠±1. Use actual prefix square owners and native/ordinary distinction as in the prior note. Thus native actual odd owner p has d_p=ord_p(a)=ord_(p²)(a), τ_p=ord_p(b)=ord_(p²)(b)>1, h_p=d_p/τ_p, and its true shifted exponent phase s_p mod d_p satisfies gcd(d_p,s_p)=h_p. Denote by C(N) the number of all actual distinct square prime owners through N.

Suppose B=N/(1+C(N))→∞ along a sequence, put L=log B, and suppose the original fixed family is eventually nonsquarefree. A selected bank P(N) of genuine native prefix owners is called a pure covering bank here if every sufficiently late n≤N has an ordinary or selected native square owner (additional unselected owners irrelevant). Then necessarily

    #P(N) ≫_{a,c,n0} (L/log L)^2.                         (T)

In particular K=O(L) (and even K=o(L²/log²L)) is IMPOSSIBLE for such a pure bank. This is not an unconditional assertion about the actual C(N) or a claim that the pure bank exists.

Pure short-recurrent variant: if every sufficiently late n≤N has an ordinary or selected native square owner with full period ord_(p²)(a)≤N^α, fixed 0≤α<1, drop the prefix-count hypothesis and take L=log N. Count only eligible owners with that period bound in the covering bank. Then (T) holds with constants also depending on α.

The proof constructs a good adaptive anchor and, on its CRT progression, a nonempty large family of genuine rows avoiding ALL selected native prime-power target directions, ordinary owners and every selected multi-factor direction if K≤a sufficiently small multiple of (L/log L)^2. In particular it compares ordinary/composite coverage to the actual density of survivors of the prime-power sieve, rather than merely to the original progression density.

## 1. Additional forbidden pair labels

Fix 0<θ<1 (θ<1−α for the pure recurrent variant), Q=floor(θ L), z=floor(γ L/log L) with γ sufficiently small. Then sqrt Q<z<Q. Suppose

    K=#P(N) ≤ δ z²,

where δ>0 is a sufficiently small constant to be fixed below. Set δ_0=1/log L.

Reuse the anchor, CRT participation and pair choices of the earlier random valuation-unit theorem, as follows. Its cheap predecessor closure H_base has log cost o(L), support≤Q, contains every p−1 for primes p≤Q and every p≤Q0=Q/f itself, f→∞ slowly (e.g. loglog Q), Q0≫sqrt Q. This is the previously audited predecessor sieve lemma. Write B_ℓ=v_ℓ(H_base). Independently select CRT participation I_ℓ, mandatorily for ℓ≤z, and with probability 1−ℓ/Q for z<ℓ≤Q. Set J_ℓ=max(1,floor(z/ℓ)). When selected, choose uniformly among the allowed valuation-unit pairs (V,w) of the first J_ℓ integer depth levels V≥B_ℓ with at least (ℓ−1)/2 allowed residues w∈F_ℓ^*. When unselected, V=B_ℓ and no unit condition. Each particular pair has selected conditional probability at most 2/[(ℓ−1)J_ℓ].

First forbid the actual pairs (u,w) of **every** prefix native owner with prime-power τ_p=ℓ^e≤Q: here u=v_ℓ(h_p)<v_ℓ(d_p), w=s_p/ℓ^u modℓ. From the actual height inventory in the prior proof, the number of forbidden pairs at ℓ is ≤O_b(sqrt(Qℓ/logℓ)). Indeed distinct pairs use distinct actual p; at most ℓ−1 labels at each depth u, and each p has log p≥(u+1)logℓ while total log mass over τ=ℓ^e≤Q is O_b(Q). Their skipped-depth budget over ℓ≤Q is O_b(Q/sqrt(log Q))=o(L).

Next for each ℓ≤Q and pair (u,w), compute the finite genuine bank weight

    μ_ℓ(u,w)=Σ_{p∈P(N): τ_p=ℓ^e>Q, e≥2, phase pair=(u,w)} ℓ^{-(e−1)}.

Forbid every pair with μ_ℓ(u,w)>δ_0. The number of newly forbidden pairs at ℓ is at most δ_0^{-1} Σ_{p∈P:τ_p=ℓ^e>Q}ℓ^{-(e−1)}. Their extra skipped-depth cost, summing over ℓ≤Q, is therefore

    O(δ_0^{-1} Σ_{p∈P,τ_p=ℓ^e>Q} log ℓ /[(ℓ−1)ℓ^(e−1)])
       ≪ K (log L)^2 / L ≪ δ γ² L.                         (1)

Here log τ/τ≤log Q/Q for τ>Q large, and ℓ/(ℓ−1)≤2. This bound counts true selected owner labels only; no upper bound on all p is used for the second bank. A depth level can be bad only if more than half its ℓ−1 labels have been forbidden. Hence J good levels can be reached within B_ℓ+J_ℓ−1 plus at most twice the forbidden label count divided by ℓ−1, as in the prior pair anchor. This proves the budget estimate (1) for all realizations, including arbitrarily large h.

Set H=∏_{ℓ≤Q}ℓ^{V_ℓ}, P_*=∏_{ℓ:I_ℓ=1}ℓ. For every selected ℓ choose the multiplier residue m_*≡w(H/ℓ^V)^(-1) modℓ, so its exponent t=Hm has exactly the selected valuation and unit label. Combine by CRT. On these rows the prior phase compatibility and compressed period identities hold exactly.

The H cost is O(z log z)+o(L)+O(δ γ² L)≤θ L/4 for small γ and δ. Expected log P_*=Q/2+o(L), variance O(Q logQ)=o(L²) by PNT and independent selectors. Hence the good-cost event H P_*≤B^θ has probability 1−o(1). In pure recurrence replace B by N. On good cost the AP parameter j runs through a consecutive interval of length R=M/P_*+O(1) with M=floor((N−n0)/H), m=m_*+P_*j; thus R≫N/B^θ. The native and ordinary phase identities from the prior theorem are used only on actual hits.

## 2. Prime-power-direction cylinders and their mass

For a chosen anchor, a compatible native owner's multiplier phase m is one residue mod s=d_p/gcd(d_p,H), and its CRT parameter j is one residue mod

    v=s/gcd(s,P_*).

If the multiplier or CRT phase is incompatible, it has no hits. At any selected ℓ, compatibility implies v_ℓ(s)=v_ℓ(τ_p), including equality 0 if ℓ does not divide τ_p, while at unselected ℓ one only needs v_ℓ(s)≥v_ℓ(τ_p). This follows from the actual gcd identity gcd(d_p,t)=h_p and the prescribed exact valuation t=V at selected primes. Hence v has selected ℓ exponent e−1 if e=v_ℓ(τ_p)>0. In particular each compatible selected-bank p with τ_p=ℓ^e imposes one projected residue cylinder for j as follows:

- If ℓ selected, e≥2 because prime-power τ_p≤Q has been forbidden, and the projection is modulo ℓ^(e−1).
- If ℓ unselected, it is modulo ℓ^e (even if the actual j period has greater ℓ depth).

Only the selected bank's prime-power directions are projected. At each prime ℓ take the union U_ℓ of these residue cylinders. Cylinders modulo powers of one prime are either disjoint or nested; remove contained cylinders to express U_ℓ as disjoint residue classes, at most one per originating owner. Let m_ℓ be this number and s_ℓ their sum of reciprocal moduli (exact Haar density). Then Σ m_ℓ≤K. All prime-power owners are eliminated by excluding every U_ℓ, independent of how other factors of h or d behave.

If ℓ selected, the pair is not forbidden, and all compatible projected owners have matching pair. The second forbidden bank gives s_ℓ≤δ_0. If ℓ unselected then ℓ>z. Prime directions there have at most O_b(ℓ/logℓ) actual primes by the log-height product numerator(b^ℓ−1) and p≥ℓ+1. Hence their cylinder density ≤O_b(1/logℓ). Composite prime-power directions contribute at most K/ℓ²≤δ. Thus for large L,

    s_ℓ ≤1/log L at selected primes,
    s_ℓ ≤δ+O_b(1/log z)≤1/4 at unselected primes              (2)

if δ chosen sufficiently small. This uniform non-full-coverage property is crucial for the survivor sieve; repeated/nested labels cannot secretly fill a prime's residue space.

Put S=Σ s_ℓ. We bound its unconditional expectation by upper-counting the original projected cylinder mass before removing overlaps. For τ_p=ℓ prime≤Q, selected kills it and otherwise unselection probability ℓ/Q gives expected density ≤1/Q (for mandatory ℓ it is zero); for τ_p>Q prime direct density ≤1/Q. Composite prime powers τ≤Q are killed because ℓ≤sqrt Q<z. For τ=ℓ^e>Q, e≥2, expected projected density ≤

    ℓ^(-e) [(1−ρ_ℓ)+ρ_ℓ ℓ·2/((ℓ−1)J_ℓ)]
        ≤ 8/[z ℓ^(e−1)] ≤ 8/(z sqrt Q),

taking unselected beyond Q with probability one. Here ρ_ℓ is participation probability, and matching the actual (u,w) pair is necessary when selected. The forbidden-pair modifications can only lower the match upper bound. Thus

    E S ≪ K/L + K/(z sqrt Q) ≪ K/L.                         (3)

In particular for K≤δ z², E S=O(L/log² L). By Markov one may require S≤C_2(1+K/L) with probability ≥3/4 (or any fixed probability arbitrarily close to one by choosing C_2 large).

## 3. Conditional upper mass of an ordinary or multi-factor owner

For a general eligible owner p compatible with the chosen anchor and CRT, its j period v is the actual compressed period s/gcd(s,P_*), where s=D_p/gcd(D_p,H) and D_p=ord_(p²)(a). Its symbolic CRT main contribution is 1/v. Let it be zero if incompatible. For any v positive define the survivor-density correction

    A(v)=∏_{ℓ|v}(1−s_ℓ)^(-1).

From (2), bounding selected primes by log inverse factor ≤2/log L and unselected primes ℓ>z by log inverse factor an absolute constant, we have uniformly

    log A(v) ≤ (2/(log L))·(log v/log 2)
               + C·(log v/log z)
             ≤ (C_3/log L) log v.

Put η_L=C_3/log L→0. Thus A(v)≤v^{η_L}; for v≤L^D with fixed D, A(v)≤e^{C_3D}, a fixed constant. This controls conditioning on any owner's actual period even when that period intersects the sieve primes.

For a selected native p with at least two DISTINCT prime factors in τ_p, the earlier pair expectation gives E[1/v] ≤64/z², since τ denominator and matching pair factors are unaltered when additional labels are forbidden. More explicitly at any selected ℓ|τ phase pair requires matching probability≤2/[(ℓ−1)J], cancels CRT factor ℓ, and each direction factor contributes ≤8/[z ℓ^{e−1}]: any other requirement only reduces probability. For v≤L^D, weighted mass A(v)/v is ≤e^{C_3D}/v. For v>L^D it is ≤L^{-D(1−η_L)}. With fixed D=6, summing over at most K≤O(L²) multi-factor owners yields

    E Σ_{p selected,ω(τ_p)≥2} A(v_p)/v_p ≤ C_4 K/z² + o(1).

C_4 is a fixed constant depending on the preceding uniform bounds. By choosing δ sufficiently small, Markov allows this total to be ≤1/8 with probability ≥7/8.

For ordinary owners p, the earlier wild pair calculation is unaffected by additional forbiddances and gives

    E[1/v] ≤ C·4^ω(τ')/(p τ')    for p>Q0,  τ'=ord_p(b).

Recap: p≤Q0 frozen by H_base; if p≤Q divides H it is frozen because p−1|H. Otherwise p∤H. At selected ℓ|τ' the tame phase match cancels the CRT factor ℓ in expectation. If p itself selected, compatible p-free H requires V_p=0 and the full p² phase imposes one further unit label modulo p (or no hit); its matching probability cancels the wild CRT factor p up to an absolute constant. That pair is distinct from all tame factors since τ'|p−1. If p unselected, its wild period remains in v. This yields the bound by independence of prime-local choices. The additional weight satisfies A(v)≤v^{η_L}≤p^{2η_L} since full period≤p(p−1). Therefore

    E Σ_{ordinary p} A(v_p)/v_p
       ≤ C Σ_{p>Q0} p^{2η_L} 4^ω(τ')/(p τ') =o(1).         (4)

Indeed 4^ω(τ')≪ (τ')^(1/4) with absolute constant. On each dyadic height block [X,2X], τ'≤X^(1/3) primes number O_b(X^(2/3)/log X) by the fixed target numerator product, and contribute O_b(X^(-1/3+2η_L)/log X). Others contribute O(X^(-1/4+2η_L)/log X) by Chebyshev. For all sufficiently large L, η_L≤1/16 so both tails converge uniformly and vanish as Q0→∞. No upper count on ordinary prefix owner set is needed for this expectation.

Choose one anchor on the intersection of good cost, S≤C_2(1+K/L), weighted multi-factor mass≤1/8 and weighted ordinary mass=o(1) (e.g. square root of the vanishing expectation threshold). Such an anchor exists by the probability bounds above and union bound. It uses only genuine actual bank information; no claim that it is computationally efficient. In the subsequent sieve this H and all CRT choices are fixed.

## 4. Exact finite sieve over p-adic cylinder unions

For the chosen anchor put Π=∏_ℓ(1−s_ℓ), product over the finitely many nonempty projected unions. As s_ℓ≤1/4, Π≥exp(−2S)≥exp(−O(1+L/log² L))=exp(−o(L)). We show that the number R_0 of actual j in the consecutive AP parameter interval avoiding every U_ℓ is

    R_0=(1+o(1))R Π.                                       (5)

For a subset F of distinct sieve primes, the intersection of the U_ℓ for ℓ∈F is the disjoint union of ∏m_ℓ residue classes modulo products of powers of pairwise distinct primes, with density ∏s_ℓ. CRT counting on the interval therefore gives

    #{j∈∩_{ℓ∈F}U_ℓ}=R ∏s_ℓ+O(∏m_ℓ),

even for arbitrarily large primes or product moduli larger than R. Use alternating Bonferroni inclusion-exclusion through an even and an adjacent odd order r, with r=O(1+S+log L) chosen sufficiently large. For nonnegative densities, their j-th elementary symmetric sum is ≤S^j/j!. Hence the absolute main-tail error beyond r is ≤Σ_{j≥r}S^j/j! ≤2(eS/r)^r for r≥2eS (and zero if S=0), and with a large constant in r it is ≤Π L^-10. The elementary CRT rounding total through both truncations is at most

    E=O((K+1)^(r+1))=exp(O((1+S+log L)log(K+1)))=exp(o(L)),

since K≤δ z² and S=O(1+L/log²L). If K=0 read E=O(1) and no sieve is needed. Thus E/(RΠ)→0 because R≫N/B^θ≥B^(1−θ), proving (5). This is a low-order finite inclusion-exclusion argument, not a heuristic independence assumption or a full CRT solution beyond the exponent interval.

For any residual owner with actual parameter congruence j≡j0 mod v, IGNORE all sieve primes dividing v for the purpose of an upper bound. At every other ℓ the AP parameter transformation j=j0+v k is bijective modulo every ℓ-power, so it gives exactly the same cylinder densities and number of disjoint residues as above. The interval of k has length R/v+O(1). The same truncated sieve upper bound, uniformly for every v (even v≫R), gives

    #surviving hits of that owner
      ≤ (1+O(L^-10)) (R/v) Π_v + O(E),
    Π_v=∏_{ℓ∤v}(1−s_ℓ)=Π A(v).                            (6)

Indeed main-tail bound ≤Π L^-10≤Π_v L^-10, and CRT rounding for R/v+O(1) is absorbed by E. This is the crucial survivor-density correction, not just a comparison to the original R.

## 5. Contradiction and pure-recurrent version

On the chosen anchor every selected prime-power owner has no hits among the R_0 survivors by construction. All ordinary and selected multi-factor owners together cover, using (6),

    at most (1+o(1))RΠ
                 [Σ_{ordinary}A(v)/v + Σ_{multi-factor}A(v)/v]
                 + O(C(N) E)
      ≤ (1/8+o(1)) RΠ + O(C(N)E).

Rounding C(N) E/(RΠ)≪B^(θ−1) exp(o(L))=o(1), as R≫N/B^θ. This is strictly below R_0=(1+o(1))RΠ, which tends to infinity. Thus a positive fraction of these genuine survivor rows has neither ordinary nor selected native ownership. Finitely many squarefree exceptions cannot account for that many rows. The hypothesis of eventual nonsquarefreeness with a pure selected cover is contradicted. Therefore K>δ z² for a fixed δ and γ, which proves (T).

For the pure short-recurrent variant restrict all symbolic masses and unions to eligible owners with full period≤N^α. The good-cost event gives R≫N^(1−θ) with L=log N. Every compatible j period v≤N^α, so

    E /[(R/v)Π_v] ≤ exp(o(L)) N^(α−1+θ)=o(1)

uniformly. The rounding in (6) is thus multiplicatively o(1) of each owner's main, and can be summed over all eligible owners without C(N). The same pure-cover contradiction follows.

In both versions this eliminates every bank of K=o(L²/log²L), and in particular the near-linear heavy native direction regime, by finding many actual rows that survive all selected prime-power directions and their other eligible owners. The remaining obstruction is the inventory of genuine higher-factor-direction and singleton first-hit owners, not overlap alone. No fixed-shift squarefree-infinitude theorem or global common-Wieferich upper bound is asserted.


## 6. Ordinary large-period owner pressure without any prefix-count hypothesis

The preceding survivor construction implies a direct alternative for the previously uncontrolled ordinary high-period branch. Fix any 0<β<1 and choose 0<θ<1−β. Put L=log N (NOT log B). Let P(N) be any selected native actual prefix bank of size

    K≤c_β (L/log L)^2

with sufficiently small fixed constant depending on β and the fixed data. No bound whatsoever on C(N), and no native full-period restriction, is assumed.

There is an adaptive CRT interval of ≥N^(1−θ−o(1)) actual rows t=n−n0 with n≤N which avoid every selected native owner and every ordinary owner p≤N^β. If the original family is eventually nonsquarefree, each of these genuine late rows instead requires an UNSELECTED native owner or an ordinary owner p>N^β.

In particular, if P(N) comprises ALL native actual prefix owners and satisfies the size bound, the family being eventually nonsquarefree forces at least

    N^(β−o(1)) DISTINCT actual ordinary square owners p>N^β through N,       (8)

each with true period ord_(p²)(a)≥p ord_p(b)>N^β and at most N^(1−β)+1 total occurrences in the original exponent prefix. If the full native prefix count is o((log N/loglog N)^2) along a sequence, this holds for every fixed β<1 on that sequence; consequently the ordinary prefix owner count is at least N^(1−o(1)) there, and for each β arbitrarily close to 1 these owners have only correspondingly small-power repetition count. It is a genuine large-owner demand, not proof that all of these primes are strict first-hit singletons (p>N).

Proof. In the entire construction §§1–4 use L=log N, θ<1−β, and include in the ordinary summations ONLY actual ordinary prefix owners p≤N^β. The chosen H, CRT modulus P_*, forbidden native pair labels, prime-power cylinder sieve, K bound, expected projected mass S, relative survivor corrections A(v), and all native/composite terms are unchanged. The ordinary weighted sum estimate (4) applies a fortiori to the truncated bank. Choose one good anchor exactly as in §3. Then R≫N^(1−θ), and Π=exp(−o(L)), E=exp(o(L)) as before. Rounding in (6) is now at most

    O((N^β+K) E)=o(R Π),

because the exponent margin 1−θ−β is strictly positive. This uses the elementary count of actual relevant ordinary primes ≤N^β and the small selected native bank; it does NOT require any bound on the count of ordinary primes above N^β or on the full C(N). Thus at least (1/2)R Π≥N^(1−θ−o(1)) of the actual CRT rows avoid all the included owners. If eventually nonsquarefree, all but finitely many of these rows require the stated additional ownership.

If there are no unselected native owners, let p>N^β be an actual ordinary owner of any such row. All prime factors of H and P_* are ≤Q≪log N, so p∤H P_*. Its true square period is D=p d with d=ord_p(a); after CRT the j-period v=D/gcd(D,H P_*) retains p, hence v≥p>N^β. It can hit at most R/N^β+1 CRT rows even BEFORE the survivor restrictions. Since R≫N^(1−θ)≫N^β, the ≥(1/2−o(1))RΠ required rows need at least ≫N^β Π=N^(β−o(1)) distinct such ordinary primes. The tame target order divides d, giving D≥p ord_p(b); its occurrence count in all n≤N is at most N/D+1≤N^(1−β)+1. This proves (8).

Finally, for any fixed β the preceding contradiction threshold c_β is positive. If the native bank is o((log N/loglog N)^2) along the sequence then it meets each fixed threshold eventually; apply (8) for all fixed β<1 to obtain the stated near-linear lower exponent for ordinary owner counts. No uniform choice β(N) or claim of a matching upper count is needed.

Conditional consequence in concrete global terms: if the complete common-Wieferich prime count for a and c satisfies

    W_{a,c}(X)=o((loglog X / logloglog X)^2),

then all actual native prefix owners meet the small-bank hypothesis, because every p²|a^n+c implies p≤exp(O_a,c(N)) and a native actual hit entails c^(p−1)≡1 mod p². If in addition for some fixed ε>0 the number of distinct ordinary square owner primes through N is O(N^(1−ε)) along an unbounded sequence, the fixed shifted family has infinitely many entirely squarefree values: otherwise (8) with β>1−ε contradicts that count. Either global hypothesis is unproved here; the value of the statement is the separation of the high-period ordinary demand from the native bank, without assuming the full C(N) is sublinear.
