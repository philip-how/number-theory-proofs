# Actual fixed odd shifts: fresh wild-digit sources at every diverging owner height

2 January 2027. AI-assisted partial proof. This extends the [actual compressed-rank source bank](independent-shift-actual-depth-source-bank.md) to wild relative digits for both above-native and native-plateau owners, then removes fixed height cutoffs. It forces genuine fresh sources at their actual depths; it does not rule out singleton square divisors.

---

## Part 1: High surplus square owners force actual fresh wild source banks

2 January 2027. AI-assisted companion to the independent-shift compressed-rank tame detector. It uses the SAME owner-independent dyadic good center/offset bank and small palette, now applying the exact neighboring ratio at the actual prime-power center modulus rather than just modulo p.

**Theorem.** Fix odd nonzero c and constants 0<a<1, 0<β<1/2, 2β<γ<1. On density-one integer centers n and relative-density-one prime centers, for every actual odd owner prime p|2^n+c with
  p≥exp((log n)^γ),     h=v_p(2^n+c)>w_p,
where D=ord_p2, w_p=v_p(2^D−1), the following holds. There are at least (log n)^{β−o(1)} distinct genuine fresh prime sources q in physical plus neighbors 2^{n±r}+c with r of order n^a, such that:
* q∤(2^n+c)(2^n−c), and compressed order d_q/gcd(d_q,L)>(log X)^β for the companion's dyadic L=(log X)^{o(1)};
* writing h_q for the actual source depth at its chosen neighbor, and w_p(q)=v_p(q^{p−1}−1), one has
    v_p(h_q)+ w_p(q) ≤ w_p. 
Here q≠p automatically and w_p(q)≥1. In particular if the central owner is ordinary to base two (w_p=1) and has actual square depth h≥2, then some bank of ≥(log n)^{β−o(1)} truly fresh actual source primes q has p∤h_q and q^{p−1}≠1 mod p². This is nonvanishing of the source's principal p-adic log at the CENTRAL owner's modulus, not q's own Wieferich status, nor a claim h_q=1. No owner height upper bound.

### 1. Exact ratio modulo the actual depth

Use the companion's independently verified bank (choose r=L v for prime v∼X^a/L), which retains 1−o(1) offsets on each good center and ensures every noncanceling source fresh from both central signs, occurring on only one neighbor. The palette of all signed depths for compressed order ≤T=(log X)^β has cardinality at most B_X=exp((log X)^{2β+o(1)}). These statements involve actual integer valuations, independent of p and of which unit modulus is used for discrete logs.

Since p≥exp((log n)^γ), D≥log p/log2≫L, using p|2^D−1. Hence D∤L. The condition D|r amounts to D/gcd(D,L)|v; the latter can hold for at most one prime v. Discard that one to make both actual neighbor integers p-units. Since 2^n≡−c mod p^h by exact center ownership (p∤c), the identical algebra gives
  (2^{n+r}+c)/(2^{n-r}+c) ≡ −2^r mod p^h.
The unit group (Z/p^h)^* is cyclic of order M=(p−1)p^{h−1}, choose generator g_h and write b_x=ind_{g_h} x mod M. LTE proves ord_{p^h}2=D p^{h−w_p} because h>w_p. Thus gcd(b_2,M) has exact p-primary exponent w_p−1, and b_2 exact p-valuation w_p−1 modulo p^{h−1}. Project the ratio's additive log to Z/p^{w_p} (valid since h−1≥w_p). The contribution from −1 vanishes there, since b_{−1}=M/2. Consequently
  ∑_q (v_q(2^{n+r}+c)−v_q(2^{n-r}+c)) b_q ≡ L v b_2 mod p^{w_p}.
Since p≫L and p∤L, RHS takes p distinct values as v runs mod p (injective on those p classes).

### 2. Palette comparison with p and extraction

If every high compressed source term in this congruence vanished mod p^{w_p}, the RHS would have to come from the small compressed palette of size B_X. The number of such prime offsets v≤2V is at most O(B_X(V/p+1)), V=X^a/L. Relative to ≍V/log V primes in (V,2V] this is o(1), uniformly all such p,h,w_p, because log p≥(log X)^γ(1−o(1)) dominates log B_X and log V≫log B_X. On each remaining offset a fresh genuine source q of high compressed rank has weighted discrete log not divisible by p^{w_p}; since it divides just one neighbor this means v_p(h_q b_q)≤w_p−1.

For any p-unit q, the order-lifting formula and cyclic group identify min(v_p(b_q),h−1)=min(v_p(q^{p−1}−1)−1,h−1). Indeed the order of q modulo p^h has p-part p^{max(0,h−v_p(q^{p−1}−1))}, as follows from reducing mod p first and LTE. Since the selected weighted term has valuation at most w_p−1<h−1, the relevant q valuation is not capped; substituting yields v_p(h_q)+w_p(q)≤w_p exactly.

As in companion §4, activation of any selected source q in either sign requires prime v in one class modulo compressed rank d_q/gcd(d_q,L)>T, so each q occurs on O(loglog T/T) proportion of offsets by BT for moduli ≤√V and raw counting otherwise. At least ≫T/loglog T distinct q result. The bank and center exceptional set are independent of p, and every palette bound is uniform in owners, hence the theorem holds simultaneously.

Scope: covers all sufficiently high ordinary actual square owners and high ABOVE-native surplus owners, even for independent c, without requiring a large tame prime factor. Native plateau owners with h≤w_p need a different argument, as their central base-two wild coordinate is trivial on p^h. This is an actual source-depth/log constraint, not an owner exclusion.


---

## Part 2: Native-plateau actual square owners: fresh first-owner wild digit source bank

2 January 2027. AI-assisted companion to the independent-shift compressed-rank actual depth bank and above-native wild detector. This reaches the complementary genuine native plateau regime h≤w_p, including actual isolated high-index Wieferich divisors of 2^n+1, by the first missing digit of the exact neighboring ratio. The palette and all filtering are exactly the previously audited center-independent actual integer ones.

**Theorem.** Fix odd nonzero c, 0<a<1, 0<β<1/2 and 2β<γ<1. On density-one integer centers n and relative-density-one prime centers n, let p be ANY actual odd prime with h=v_p(2^n+c)≥1, native base depth w_p=v_p(2^D−1), D=ord_p2, satisfying
  1≤h≤w_p,         D≥exp((log n)^γ).
Then there are at least (log n)^{β−o(1)} distinct actual source primes q in the physical neighbors 2^{n±r}+c, r of order n^a, fresh from both central signs, of compressed rank d_q/gcd(d_q,L)>T=(log X)^β (with dyadic L=(log X)^{o(1)} as before), such that, writing h_q for their exact ACTUAL depth in their selected neighbor,
  v_p(h_q)+v_p(q^{p−1}−1) ≤ h.
This is a genuinely fresh source bank at the first owner digit, not merely a lower cyclotomic-factor bank. For actual native plus-one owner p with D=2n (any height), the D threshold holds automatically for large n, and h=w_p by exact valuation of 2^n+1 (p odd). A square owner h≥2 still need not be excluded; the witness h_q can exceed one. No conclusion about q's own base-two Wieferich status other than the specified relative-to-p digit.

### 1. Ratio at the first missing digit

Fix a good center and use the companion bank with r=L v, v prime in (V,2V], V=X^a/L. Its universal filters leave 1−o(1) offsets; every nonzero signed valuation difference is fresh and occurs on exactly one neighbor. Its small compressed source palette cardinality is at most B_X=exp((log X)^{2β+o(1)}). The retained center set, filters and palette bound do not depend on p.

Since D≥exp((log n)^γ), we have D>L and p>D>L. Put D'= D/gcd(D,L), which exceeds exp((1−o(1))(log X)^γ). Delete the at most one prime v for which D'|v, ensuring both neighbors are p-units. Write central exact owner digit A=(2^n+c)/p^h mod p, A≠0, and z=2^r mod p^{h+1}. Expand in Z/p^{h+1}, whose relevant denominators are units (z≠1 modp, p∤c). Since 2^n=−c+p^h A mod p^{h+1},
[
 \frac{2^{n+r}+c}{2^{n-r}+c}
 \equiv -z\left(1+p^h \frac{A}{c}\frac{z+1}{1-z}\right) \pmod{p^{h+1}} .
]
Indeed first numerator =c(1−z)+p^h A z and second =−c(1−z)/z+p^h A/z; divide using (1+x)^{-1}=1−x mod p^{h+1} for x multiple of p^h and h≥1. Reduce the rational coefficient modulo p.

The group (Z/p^{h+1})^* has order (p−1)p^h and generator g; project additive discrete logs b_x to Z/p^h. The log of −1 vanishes; LTE shows b_2 is divisible by p^{h−1} since h≤w_p, with exact valuation h−1 if h=w_p, and zero modulo p^h if h<w_p. The last factor 1+p^h u maps to a nonzero constant times u p^{h−1} modulo p^h. To see this, g^{(p−1)p^{h−1}} generates the order-p kernel of reduction mod p^h and equals 1+κ p^h with κ a p-unit; raising to u/κ gives the required element, and (p−1)p^{h−1} has exact p-valuation h−1. Thus there are constants a_0,b_0∈F_p with b_0≠0, and a_0≠0 precisely for h=w_p, such that the log equation is
  ∑_q [v_q(2^{n+r}+c)−v_q(2^{n-r}+c)] b_q
      ≡ p^{h−1} F(v) mod p^h,
  F(v)=a_0 L v+b_0(2^{L v}+1)/(1−2^{L v}) mod p.                 (1)
No unknown approximation or unspecified lift is used: this is the actual center's exact nonzero owner digit A.

### 2. Uniform collision theorem at every owner height

Consider all integers v in (V,2V] except those with 2^{Lv}=1 modp, so denominator exists. If a_0=0, the Möbius transform (z+1)/(1−z) is injective on F_p\{1} since p odd. Each fiber has O(1+V/D') positions.

If a_0≠0, fix a positive difference j≤V+1, put s=2^{Lj} modp, x=2^{Lv} modp. Equality F(v+j)=F(v) for two valid positions gives
  a_0 L j (1−s x)(1−x)+2b_0(s−1)x=0.                        (2)
For p∤j the leading coefficient a_0 L j s is nonzero (p∤L), so (2) has at most two roots x. Each x comes from O(1+V/D') actual positions v. For p|j, the linear term in j disappears and Möbius injectivity requires s=1, hence D'|j. Such differences are multiples of pD' because D'|p−1. They number O(V/(pD')), each with at most O(V) pairs. Summing over j covers all unordered distinct equal-value pairs, bounded by O(V(1+V/D')+V²/(pD'))=O(V+V²/D'). Therefore each fiber of F has O(√V+V/√D') positions (the trivial O(1) included since V→∞). This uniform bound also includes a_0=0.

If every high-compressed source term in (1) were zero mod p^h, the target p^{h−1}F(v) would belong to the palette of at most B_X small-compressed signed log sums. At most B_X values of F(v) can satisfy this (the map F_p→Z/p^h, y↦p^{h−1}y is injective). The total number of such prime offsets is bounded by B_X O(√V+V/√D'); relative to ≍V/log V primes in (V,2V] it is o(1), since log B_X=(log X)^{2β+o(1)} and both log V and log D' dominate that exponent, by γ>2β. In particular the collision bound does not assume p>V or D'>V, and works uniformly for each actual p at arbitrary height.

### 3. Extract actual depth with the precise relative wild bound

On every surviving offset some high-compressed q has nonzero weighted signed term mod p^h; by companion filtering it is genuinely fresh and divides just one neighbor. Its term is ±h_q b_q, so v_p(h_q b_q)≤h−1. For any p-unit q, exact LTE and cyclic order at p^{h+1} give
  min(v_p(b_q),h)=min(v_p(q^{p−1}−1)−1,h).
Thus a nonzero selected weighted term is uncapped and indeed v_p(h_q)+v_p(q^{p−1}−1)≤h. As before prime-v activation in at most one compressed-rank class per sign, BT at d'≤√V and raw counting otherwise, gives normalized activation O(loglog T/T), hence ≫T/loglog T distinct sources. All exceptions are owner-independent except the uniformly o(1) palette-bound deletion and at most one prime v; consequently the theorem holds simultaneously for all satisfying owners on each good center.

For h>w_p one can instead use the companion's simpler exact ratio modulo p^h and bound v_p(h_q)+v_p(q^{p−1}−1)≤w_p without a large D assumption beyond p≥exp(log^γ n). The present proof genuinely covers h≤w_p where the tame-base ratio modulo p^h had a trivial wild component. It does not prove the required fixed-shift squarefree infinities.


---

## Part 3: Adaptive-scale actual tame and wild fresh-source detector at arbitrarily slowly growing owner height

2 January 2027. AI-assisted unified strengthening of the independent-shift compressed-bank tame, above-native surplus and native-plateau wild theorems. The logarithmic cutoffs in those earlier statements were convenient, not intrinsic. The only new issue at extremely slow scales is counting PRIME offsets in the target fibers without a logarithmic loss; the present note addresses this explicitly by Brun–Titchmarsh and a split collision argument.

Fix odd nonzero c, 0<a<1, 0<β<1/2. Let F(X)→∞ be any function of dyadic X=2^j, with F(X)≤X. Then on density-one integer centers n and relative-density-one prime centers (put X<n≤2X), the following hold simultaneously for every actual odd p|2^n+c. Write D=ord_p2, k=(p−1)/D, h=v_p(2^n+c), w_p=v_p(2^D−1).

* **Tame primary:** for every prime ℓ and j≥1 with ℓ^j|D and ℓ^j≥F(X), letting t=v_ℓ(k), there are ≫_a (log F)^β/logloglog(10+F) distinct actual fresh source primes q in physical plus neighbors at offsets r of order X^a, with compressed order above T=(log F)^β and v_ℓ(h_q ind_g q)<t+j (g generator mod p). For j=1, recover ≤t.
* **Wild surplus:** if h>w_p and p≥F(X), there are the same many fresh sources with v_p(h_q)+v_p(q^{p−1}−1)≤w_p.
* **Wild plateau:** if h≤w_p and D≥F(X), there are the same many fresh sources with v_p(h_q)+v_p(q^{p−1}−1)≤h.

In all cases h_q denotes the source's ACTUAL depth on a selected physical neighbor, and q∤(2^n+c)(2^n−c). Compressed order is d_q/gcd(d_q,L) at the common dyadic L described below, so in particular d_q>T. The constants in the ≫ may depend on a,β,c but not on F, p, nor the prime-primary parameters. The sufficiently large dyad and exceptional center sets can depend on F. There is no arbitrary owner exclusion or squarefree-infinitude conclusion.

**Height-only consequence.** Given ANY function G(n)→∞, pick F(X)=min(X, inf_{X<n≤2X} log G(n)/log 2), with harmless truncation at positive small values. It still tends∞. Since D≥log p/log2 (p|2^D−1), every actual owner p≥G(n) satisfies both p≥F(X) and D≥F(X) for large n. Thus every such owner, whether surplus or plateau, has a growing genuine fresh actual-depth wild source bank with the uniform relative bound v_p(h_q)+v_p(q^{p−1}−1)≤min(h,w_p).

### 1. Adaptive palette and common-contact filters

Replace in the audited independent-shift compressed-bank construction
  R=(loglog F)^{1/10}, T=(log F)^β,
  q^{J_q}≥(loglog F)^4 (minimal J_q≥1 for rank d_q≤R),
  q^{J'_q}≥(log F)^4 (minimal J'_q≥1 for rank d_q/gcd(d_q,L)≤T).
Take L=lcm(1,...,⌊R⌋, all d_q q^{J_q} of rank≤R). As in the companion, number rank≤R primes is O(R²), q≤2^R so
  log L≪R³+R² logloglog F+R=o(loglog F).
Hence L=(log F)^{o(1)}≤(log X)^{o(1)}. The offset interval is still V=X^a/L, v prime in (V,2V], r=L v, so log V∼a log X uniformly.

Verify the companion's filter estimates with these scales:
1. Low rank freeze failure probability for center is O(R² loglog(3R)/(loglog F)^4)+X^{-1+o(1)}=o(1) by the same exact one-phase count modulo d_q q^{J_q}, all moduli X^{o(1)}. Every retained low rank valuation cancels in neighboring ratio.
2. Higher common contacts with d_q|2Lv but d_q∤2L have d_q=e v, e|2L. Their union probability for fixed v over centers remains O_a(τ(2L) loglog X/log X + τ(2L) X^{a−1}/log X)=o(1), since τ(2L)≤L=(log X)^{o(1)}. This uses the same global count O(d/log d) of rank d primes and BT on exponent phases modulo d≤4X^a. Higher common d_q|2L surplus probability remains ≪∑_{d>R} log(2d) loglog(3d)/d²+X^{-1+o(1)}=o(1), by actual depth >w_q congruence modulo d_q q and q≤2^{2L}=X^{o(1)}. Thus all noncanceling primes are genuinely fresh and occur on just one neighbor.
3. Small compressed rank inventory d_q/gcd(d_q,L)≤T has d_q≤LT and size O((LT)^2)=(log F)^{2β+o(1)}. Removing depth≥w_q+J'_q at either neighbor costs O((LT)^2 loglog(3LT)/(log F)^4)+X^{-1+o(1)}=o(1), all moduli d_q q^{J'_q} are X^{o(1)} because q≤2^{LT}, LT=(log F)^{β+o(1)}≤log^{β+o(1)}X. The depth caps are at most (log F)^{β+o(1)}, so universal signed depth vector palette cardinality
  B_X≤exp(O((LT)^2 loglog F)) = exp((log F)^{2β+o(1)}) = F^{o(1)}.
Markov over centers and offsets gives precisely the same owner-independent density-one good centers with 1−o(1) proportion retained prime offsets. All statements in this section are valid for integer and prime centers separately by raw and BT phase counts, as in the companion.

### 2. Prime offset count in many single progression fibers

We record the needed improvement over raw counts. Suppose on v∈(V,2V] the target is injective as a function of v mod m, where m≥F^{1−o(1)}. A palette of ≤B_X values can cover at most B_X residue classes modulo m. If m≤√V, each reduced class has at most O(V/(φ(m)log V)) prime v by BT, and each nonreduced class at most one prime. Relative to ≍V/logV total prime offsets, covered fraction is
 O(B_X(1/φ(m)+logV/V))=o(1),
because φ(m)≫m/loglog(3m), m≥F^{1−o(1)}, B_X=F^{o(1)}≤X^{o(1)}. If m>√V use raw count O(B_X(V/m+1)), normalized fraction O(B_X logV/√V)=o(1). The same estimate, with B_X=1 per class, gives the familiar per-source activation bound O(loglog(3T)/T) for any compressed rank >T, since T=(log F)^β≤log^β X.

For the tame primary assertion the exact ratio log −2^r has target b_{−1}+L v b_2 mod ℓ^{t+j}, with b_2 exact ℓ-valuation t. Its modulus of injectivity is m=ℓ^j/gcd(ℓ^j,L)≥F/L=F^{1−o(1)}. At most one prime v with m|v is discarded (ensures D∤r and both neighbors p-units). Apply the progression-fiber bound: all but o(1) offsets must have a nonzero high compressed signed log term modulo ℓ^{t+j}, yielding the tame assertion by the per-source activation count. The sign constant is harmless also for ℓ=2.

For the wild surplus assertion p≥F ensures D≥log p/log2≫L, so discard the at most one prime v with D/gcd(D,L)|v. The exact ratio modulo p^h and projection modulo p^{w_p} from the earlier surplus proof give target L v b_2 of exact p-primary period p (since p>L and b_2 has valuation w_p−1). Here m=p≥F, so the same progression-fiber lemma applies. Every chosen weighted log term nonzero mod p^{w_p} yields v_p(h_q)+v_p(q^{p−1}−1)≤w_p by exact cyclic LTE order conversion. Source count again ≫T/loglog(3T).

### 3. Prime-offset collision bounds for the plateau regime

If D≥F, then p>D>L. Put D'=D/gcd(D,L)≥F^{1−o(1)} and discard the at most one v divisible by D'. The first-missing-digit proof gives target p^{h−1}f(v) in additive logs modulo p^h from ratio modulo p^{h+1}, with
  f(v)=A_0 L v+B_0(z+1)/(1−z) mod p, z=2^{L v},
  B_0≠0, A_0=0 iff h<w_p.
If A_0=0 this depends injectively on v mod D' where z≠1, by the Möbius map. Apply §2 with m=D'.

If A_0≠0, the target fiber over any fixed value is a union of at most D' residue classes modulo pD': for each z in the order-D' subgroup except 1, fixing z fixes v mod D', and f(v) fixes v mod p since p∤A_0L. CRT applies since D'|p−1. If pD'≤√V, BT counts each reduced class, with at most 1 prime per nonreduced class. Hence relative prime-offset measure of each fiber is
 O(D'/φ(pD')+D' logV/V) = O(loglog(3p)/p +logV/√V).
Multiplying by B_X=F^{o(1)} with p≥F makes this o(1), uniformly (use monotonicity of loglog(3p)/p for large p).

If pD'>√V and D'≤V^{1/4}, then p>V^{1/4}. The raw union of those D' CRT classes has at most O(V/p+D')=O(V^{3/4}) integers per fiber, so even B_X=X^{o(1)} fibers cover o(V/log V) prime offsets.

Finally if D'>V^{1/4}, use the earlier collision theorem. Each integer fiber has O(√V+V/√D') elements, because for differences j with p∤j a nonzero quadratic in z has ≤2 roots, and for p|j equality requires D'|j (Möbius injectivity), giving aggregate collision O(V+V²/D'). Thus at most O(V^{7/8}) integers per fiber in this range, and B_X=X^{o(1)} fibers again cover o(V/log V) primes.

In all regimes the small compressed palette misses 1−o(1) prime offsets uniformly in every actual owner p. The nonzero high compressed weighted log term modulo p^h then gives v_p(h_q)+v_p(q^{p−1}−1)≤h by the same exact LTE order relation as the companion. Source activation gives ≫T/loglog(3T) distinct primes. All three assertions hold simultaneously across owners because the initial retained center and offset banks are independent of p and all later deleted fractions are uniformly o(1); a separate count is made for each owner/coordinate, not a union bound over arbitrary individual p.

This adaptive argument deliberately avoids assuming that a factor log X can be absorbed in a positive power of an arbitrarily slowly growing F. The BT and collision split is essential for that generality.

