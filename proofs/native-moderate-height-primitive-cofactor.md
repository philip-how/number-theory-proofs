# A primitive cofactor character sieve for actual native depths

2 January 2027. AI-assisted proof note. This strengthens the prime-by-prime detector in [native-moderate-height-character-sieve-true-depth-bank.md](native-moderate-height-character-sieve-true-depth-bank.md), retaining all of its actual own-depth and freshness properties.

**Theorem.** Fix 0<δ<1. For all sufficiently large odd m, any s≥0, n=2^s m and actual native prime p of 2^n+1 with ord_p2=2n and p≤m^{2−δ}, write M=p−1, α=φ(M)/M, H=m/4. For a sufficiently small θ=θ(δ)>0 let R=H^θ. There are ≫_δ α H V_m(R) physical offsets t∈(H,2H] in the rough bank of the companion note such that
[
 C_t=(2^{2^s(m+t)}+1)/F_{s+2},quad F_{s+2}=2^{2^{s+2}}+1,
]
is a primitive root modulo p, and every prime factor q of C_t is fresh from both central signs, has ord_q2=2^{s+3}d' with odd d'≥R, and occurs to exactly its own first native depth w_q. The rough bank product V_m(R) is at least a constant times (log R)^{-2}.

On **each same retained physical row**, for every prime ℓ|M, there is some actual q|C_t with ℓ∤w_q and with ℓ^{v_ℓ(M)} dividing ord_p(q). Therefore the gcd of the native depths in each such cofactor is coprime to M, and the depth-weighted residues q^{w_q} collectively generate F_p^*. For each fixed ℓ there are ≫_δ α R distinct such q across the bank (thus ≫m^{θ'} with a slightly smaller θ'>0). The same q is not claimed to work for all ℓ. No conclusion of ordinary or squarefree when odd higher depths remain possible.

## 1. Simultaneous primitive-root indicator

Let x be a p-unit. The exact primitive-root indicator is
[
1_{ord_p(x)=M}=α ∑_{d|M} \frac{μ(d)}{φ(d)} ∑_{\operatorname{ord}\chi=d}\chi(x).
]
One proof writes x=g^a. The inner sum is the Ramanujan sum c_d(a), multiplicative in squarefree d, with c_ℓ(a)=ℓ−1 if ℓ|a and −1 otherwise. The outer sum factors as ∏_{ℓ|M}(1−c_ℓ(a)/(ℓ−1)), zero if any ℓ|a and otherwise ∏ℓ/(ℓ−1)=1/α. The sum of absolute coefficients is α 2^{ω(M)}. Uniformly in p, α^{-1} and 2^{ω(M)} are M^{o(1)}: e.g. fix any ε>0, use (1−1/ℓ)^{-1}≤ℓ^ε and 2≤ℓ^ε for all sufficiently large primes, and multiply the finitely many exceptional factors into constants.

Put η=2^{2^s} mod p. For the physical t interval, 2^{2^s(m+t)}+1≡1−η^t is a p-unit, and the fixed seed F_{s+2} is also a p-unit by its different order color. Divisibility of the seed into each row holds since m+t has v2=2 by t≡4−m mod8. For any character χ, evaluation χ(C_t)=χ(F_{s+2})^{-1}χ(1−η^t). The companion note §1 proves for every nontrivial χ and every residue class t mod 8e on this interval (odd squarefree e≤D), that the sum is O(√p log p), with absolute constant, independently of the character order. Hence the primitive indicator count on every such class has main α times its cardinality and error O(α 2^{ω(M)}√p log p). The trivial-character contribution is the exact interval count.

## 2. Sieve and retain genuine native depths

Use the same dimension-two rough product (m+t)(m−t), t≡4−m mod8. Write ν(e) for the number of forbidden classes mod odd squarefree e, ν(z)=1 if z|m, 2 otherwise. The primitive-root weighted nonnegative sequence has local sum
A_e=α(H/8)ν(e)/e+O(α ν(e)(1+2^{ω(M)}√p log p)).
Use lower fundamental lemma at D=H^{δ/4}, R=H^θ and θ sufficiently small in terms of δ. Summed errors
 O(α D logD (1+2^{ω(M)}√p log p))
 = O_δ(α H^{1−δ/4+o(1)})=o(α H V_m(R))
by p≤m^{2−δ}. Consequently there are ≫_δ α H V_m(R) marked offsets. The unweighted bank size S is ≍ H V_m(R).

Now remove bad offsets exactly as in the companion note §3. Pure-dyadic rank surplus fraction is
O(log² H [log(2R)/√R + √(m/log m)/H]),
and all other actual surplus events have fraction
O(log² H [log(2R)/R + m^{2/3}/H]).
Here H=m/4, R=H^θ, so both fractions are polynomially small in m and in particular o(α). The actual number of marked offsets lost is at most the count of bad unweighted offsets, o(α S), preserving ≫α S marked offsets. On the surviving ones, each pure factor occurs exactly at its seed baseline, and the residual C_t contains only nontrivial odd-rank factors, free from both central signs by their higher binary order. Every such source q has its exact first native valuation w_q by removal of all surplus events. Thus actual depth transfer is unaffected.

## 3. Group-theoretical consequence on each row

Choose g generating F_p^*, and b_q=ind_g q modulo M. Since C_t is primitive, its discrete logarithm
a_t=∑_q w_q b_q mod M
is coprime to M. For each ℓ|M, not all terms w_q b_q can vanish modulo ℓ. A term not zero modulo ℓ has ℓ∤w_q and ℓ∤b_q; the order formula ord_p(q)=M/gcd(M,b_q) gives full ℓ-primary order. This proves simultaneous coverage over the complete prime divisor set of M on each retained row. Also gcd(M,{w_q})=1, since any common factor with M would force all terms zero modulo that prime. The product of the weighted residues q^{w_q} is itself a primitive root, so their collectively generated subgroup is F_p^*.

For any fixed ℓ, select one such term per marked retained offset. The activation bound of companion §2 is O(S/R) offsets per given q (its rank d'≥R uniquely identifies the divisibility condition on m+t). Thus at least ≫α R distinct q occur. Since α≫_ε m^{-ε} for every fixed ε>0, this is polynomially large even after the simultaneous primitive-root requirement.

This theorem is a genuine strengthened source profile, not a restriction that excludes the original native p. It works across the same moderate-height sector as the companion note.
