# Large tame-order primes force fresh actual-depth source banks for independent fixed odd shifts

2 January 2027. AI-assisted partial proof. This transports the preceding native tame depth mechanism to actual fixed A_n=2^n+c, where c is any fixed nonzero odd integer (including the independent case |c|>1), without an owner-height bound. It uses an averaged low-rank freeze and a small compressed-rank discrete-log palette instead of the factorization of homogeneous plus rows.

**Theorem.** Fix c odd nonzero, any constants 0<a<1, δ>0, 0<β<1/2. On a density-one set of integer centers n, and on a relative-density-one set of prime centers n, the following holds simultaneously for all actual odd p|2^n+c. Write D=ord_p2, k=(p−1)/D, and choose g generating F_p^*. For every rational prime ℓ|D with ℓ≥n^δ, let t=v_ℓ(k). There are at least (log n)^{β−o(1)} DISTINCT actual rational source primes q dividing some physical neighbors 2^{n±r}+c with r between positive constant multiples of n^a, such that
* q∤(2^n+c)(2^n−c), i.e. genuinely fresh;
* ord_q2 exceeds (log n)^β; more strongly it has compressed rank ord_q2/gcd(ord_q2,L)>(log n)^β up to dyadic normalization, for a single L=(log n)^{o(1)} specified below;
* writing h_q=v_q(2^{n±r}+c) for the actual depth on its selected physical neighbor and b_q=ind_g(q) mod p−1, one has v_ℓ(h_q b_q)≤t (valuation modulo ℓ^{t+1}).

In particular if ℓ∤k, then h_q is prime-to-ℓ and ord_p(q) contains the full ℓ-part of p−1. This is the ACTUAL depth, not a claim that it equals a first native base-lift depth. No bound on p, no assertion that all ℓ occur, no squarefree-infinitude or arbitrary owner exclusion. It is enough that one prime factor of D exceed n^δ to obtain the bank.

## 1. Choose one small rank-freezing modulus on every dyad

Work X<n≤2X. Let R=(loglog X)^{1/10}, T=(log X)^β, ignoring harmless roundings. For odd q∤2c put d_q=ord_q2 and w_q=v_q(2^{d_q}−1)≥1. Standard order log mass gives # {q:d_q=d}≪d/log(2d), since all such q divide 2^d−1, exceed d, and q≡1 mod d (the finitely small ranks cause no problem). Furthermore at each rank d, distinct progression indices q=1+j d yield
  ∑_{q:d_q=d}1/q ≪ log(2d)/d.
Choose J_q≥1 minimal with q^{J_q}≥(loglog X)^4 for every q with d_q≤R. Choose L as the lcm of 1,2,...,⌊R⌋ and all d_q q^{J_q} over this finite inventory. It is a fixed positive integer for the dyad. Since q≤2^R, number of low rank q is O(R²), and J_q log q≤4 logloglog X+O(R), we have
  log L ≪ R³+R² logloglog X+R=o(loglog X).
Thus L=(log X)^{o(1)}, likewise τ(2L)=(log X)^{o(1)}.

Apart from o(X) integer or o(X/log X) prime centers, all actual q of rank ≤R have v_q(2^n+c)<w_q+J_q. Indeed if q^{w_q+J_q}|2^n+c its exponent n lies in at most one class modulo ord_{q^{w_q+J_q}}2=d_q q^{J_q}. Exact lift formula follows by LTE since q∤d_q. All these moduli are X^{o(1)}. Integer density of this class O(1/(d_q q^{J_q})+1/X); prime relative density O(1/φ(d_q q^{J_q})) by Brun–Titchmarsh (a nonreduced class can contain no prime n∼X as modulus <X). Sum over O(R²) terms, using d_q≤R and q≥3, costs O(R² loglog(3R)/(loglog X)^4)+X^{-1+o(1)}=o(1).

Let H=X^a, V=H/L, and choose v prime in (V,2V], put r=L v. The offsets have H<r≤2H, and n±r are positive for large X. For q of rank≤R, 2^r≡1 mod q^{w_q+J_q} by construction. On the good centers just obtained, such q has exactly the same actual depth in both physical neighbors as at center, and cancels from their valuation difference.

## 2. Delete common/frozen contacts at higher ranks

For each v consider actual q≠2, q∤c dividing both neighbors, or dividing a neighbor and either central sign. In every case d_q|2r. Indeed dividing both implies 2^{2r}=1 modq; dividing a neighbor and center plus gives 2^{±r}=1, and dividing a neighbor and center minus gives 2^{±r}=−1. Conversely, whenever q divides a neighbor and d_q|2r, both neighbors have q dividing them, and q divides one central sign, since 2^r=±1 modq. We control these common contacts in two disjoint cases.

First let d_q|2r but d_q∤2L. Since v prime, for large X v∤2L, and d_q=e v for some e|2L. For each fixed v and each e|2L, number of possible q of order d=e v is ≪d/log d. If any divides either center, n must be in one of at most two classes mod d. All d≤2r≤4X^a, hence Brun–Titchmarsh yields relative prime-center density O_a(1/φ(d)), with nonreduced phase contributing none as d<X (integer density O(1/d+1/X)). Consequently the union probability over these q and all e is
 O_a(τ(2L) loglog(3H)/log V + τ(2L) H/(X log V))=o(1)
uniformly in v. Here log V∼a log X, τ(2L)=(log X)^{o(1)}. Thus across all center-v pairs the fraction with any such contact is o(1), even relative to prime centers.

Secondly let d_q|2L and d_q>R. Then 2^r=±1 modq on every considered offset. Delete any pair where one of the two neighbors has valuation >w_q. Such a high contact implies n±r in at most one class mod d_q q. For every q with d_q|2L, q≤2^{2L}=X^{o(1)}, so the modulus is X^{o(1)} and prime-center relative density O(1/(φ(d_q)(q−1))) by BT, regardless of v. Integer center density O(1/(d_q q)+1/X). Sum over all d|2L with d>R using rank reciprocal bound from §1:
 ∑_{d>R} ∑_{q:d_q=d} (φ(d)(q−1))^{-1}
   ≪ ∑_{d>R} log(2d) loglog(3d)/d² = o(1).
The integer rounding error also o(1), as total rank≤2L inventory O(L²)=(log X)^{o(1)}. After deleting these events, any q in this second case dividing a neighbor divides both, with both valuations equal: the difference of neighbor integers 2^{n-r}(2^{2r}−1) has q-valuation at least w_q, while each neighbor valuation is ≤w_q. Unequal valuations would force the difference to have their minimum, strictly smaller than or equal to w_q; if that minimum is <w_q contradiction, and if it equals w_q both equal w_q. Hence common factors here cancel exactly.

Combining with §1, on all except o(1) fraction of center-offset pairs, every prime occurring with NONZERO valuation difference is fresh from both central signs and divides just one of the two neighbors. All excluded events are independent of the particular owner p or character.

## 3. Small compressed-rank palette

Call q small in compressed rank if d_q/gcd(d_q,L)≤T. Then d_q≤LT, so total global inventory is O((LT)^2)=(log X)^{2β+o(1)}, and q≤2^{LT}=X^{o(1)}. For every such q take J'_q≥1 minimal with q^{J'_q}≥(log X)^4. Remove any center-v pair in which a small compressed q has actual depth ≥w_q+J'_q on either physical neighbor. The modulus d_q q^{J'_q} is X^{o(1)} uniformly. For each v, valuation congruence is one class of n modulo that modulus; the same BT and integer count as §1 gives total probability
 O((LT)^2 loglog(3LT)/(log X)^4+(LT)^2/X)=o(1)
uniformly v (omit unnecessary rounding term in prime case). Thus total fraction lost again o(1).

For these retained pairs the signed valuation of each small compressed q is in [−(w_q+J'_q),w_q+J'_q]. Since w_q log q≤d_q log2≤LT log2 and J'_q=O(loglog X), each has at most (log X)^{β+o(1)} possible integer values, or twice this number (constants immaterial). The number of possible complete signed valuation vectors over all small compressed q is bounded by
  exp(O((LT)^2 loglog X))=X^{o(1)}
because 2β<1. This cardinality bound is universal, independent of owner p, ℓ and center. Thus the small compressed contribution to ANY discrete-log sum modulo a divisor of p−1 has image palette of cardinality at most X^{o(1)}.

By averaging over n and v and then Markov, for all but o(1) relative fraction of centers (integer and prime separately), a proportion 1−o(1) of prime v∈(V,2V] passes every filter in §§1–3. More explicitly sum the uniform expected bad fractions, all o(1); discard centers whose bad fraction exceeds the square root of this sum, plus the initial low-freeze failures. This yields the required owner-independent good set on each dyad and by dyadic summation globally.

## 4. Tame detection by a large ℓ-primary order coordinate

Fix such a center n, actual p|2^n+c, and ℓ|D=ord_p2 with ℓ≥n^δ, let t=v_ℓ(k), k=(p−1)/D. Since ℓ≫L and is odd, ℓ∤L, and delete the single possible offset v=ℓ. Then ℓ∤r and hence D∤r. Both neighboring integers are p-units. Their ratio modulo p is
  (2^{n+r}+c)/(2^{n-r}+c) ≡ −2^r,
since 2^n=−c in F_p and c is a p-unit. Taking logs mod ℓ^{t+1} (which divides p−1), log_g(−1)= (p−1)/2 vanishes, and b_2=ind_g2 has v_ℓ(b_2)=t, giving
  ∑_q [v_q(2^{n+r}+c)−v_q(2^{n-r}+c)] b_q ≡ L v b_2 mod ℓ^{t+1}.
Here no p-factor occurs and signed integers can be chosen positive for the large exponents under consideration. The RHS is a function of v mod ℓ injective on those ℓ residue classes, since L unit mod ℓ and b_2 exact valuation t. If EVERY high-compressed source term on left is zero mod ℓ^{t+1}, the RHS must equal one of X^{o(1)} palette values coming from small-compressed terms (§3). Therefore v lies in at most X^{o(1)} residue classes mod ℓ, and the raw number of such prime v is ≤X^{o(1)}(V/ℓ+1). Since V=X^{a−o(1)} and ℓ≥X^δ, this is o(V/log V), uniformly over all choices of p,ℓ. On the remaining 1−o(1) proportion of prime offsets, there is a source q of compressed d'_q=d_q/gcd(d_q,L)>T with nonzero term mod ℓ^{t+1}, necessarily fresh and on just one neighbor by §2. Its contribution is signed h_q b_q, yielding the desired valuation bound.

For fixed selected q, each sign occurrence requires n±Lv in its unique phase mod d_q, hence at most one residue class of v mod d'_q per sign. If T<d'_q≤√V and the residue reduced, BT gives count O(V/(φ(d'_q) log V)), which is O((V/log V)loglog(3T)/T) uniformly. If residue nonreduced it contributes at most one prime v (a prime in the class must divide the modulus and gcd of class representative and modulus fixes that prime). For d'_q>√V, raw count O(V/d'_q+1) normalized by V/logV is o(1/T). Thus each q activates on at most O(loglog T/T) proportion of all prime offsets, and selecting one such q per retained pair gives ≫T/loglog(3T)=(log X)^{β−o(1)} distinct q. This establishes the theorem.

This result is an actual-source detector for the independent shift family, not the isolated owner exclusion required to settle either fixed-shift squarefree question. In particular actual depth h_q may include an LTE surplus, although common-factor surplus was explicitly suppressed where needed for cancellation.


## 5. Strengthening to stretched-log prime powers

2 January 2027. AI-assisted corollary to the theorem above. Keep its hypotheses, β∈(0,1/2), and fix γ with 2β<γ<1. Its owner-independent good set and compressed cutoff T=(log X)^β are unchanged.

For any owner p with D=ord_p2, k=(p−1)/D, and any ODD prime ℓ and j≥1 with ℓ^j|D and ℓ^j≥exp((log n)^γ), let t=v_ℓ(k). Then the same proof yields ≥(log n)^{β−o(1)} distinct genuinely fresh physical neighbor sources q of compressed rank >T and actual depth h_q satisfying
  v_ℓ(h_q ind_g q)<t+j.
For j=1 this is precisely the original strong depth-product bound ≤t, now assuming only stretched-log threshold ℓ≥exp((log n)^γ), in place of polynomial ℓ≥n^δ. For ℓ=2 the same conclusion holds provided projection targets are taken modulo 2^{t+j}: the constant log_g(−1) may be retained instead of discarded; it has no influence on injectivity of the RHS as a function of v.

Proof. In §4 work modulo ℓ^{t+j}|p−1. The log of the neighboring ratio is r b_2+ b_{−1}; here b_2=ind_g 2 has exact ℓ-valuation t. As v runs modulo M'=ℓ^j/gcd(ℓ^j,L) the RHS L v b_2+b_{−1} is injective on these residue classes. M'≥ℓ^j/L≥exp((1−o(1))(log X)^γ). In particular D∤r unless M'|v. As M'>1, the latter can happen for at most one prime v (or none), so discard it to ensure both neighbors are p-units even if ℓ divides L in this prime-power extension. All other steps of the companion are unchanged.

The small compressed-rank palette has cardinality at most exp((log X)^{2β+o(1)}); call this B_X. For fixed p, ℓ, j, if all larger compressed source terms vanish modulo ℓ^{t+j}, then v lies in ≤B_X residue classes modulo M'. Raw candidate count ≤B_X(1+V/M'); normalized by V/log V the fraction tends to zero, since V=X^{a−o(1)} while both log M' and log V dominate log B_X. This is uniform over all owner and prime-primary parameters satisfying threshold. Remaining pairs contain fresh high-compressed q with weighted log term nonzero modulo ℓ^{t+j}, and activation bound gives original source count. A factor of ℓ in h_q is not excluded when j>1. The theorem asserts neither unrestricted owner exclusion nor squarefree infinities.
