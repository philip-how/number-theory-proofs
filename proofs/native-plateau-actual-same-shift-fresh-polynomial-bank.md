# Actual native plateau, same fixed +1 shift: fresh polynomial-rank neighbor sources in every fixed binary color

Let s≥0 be fixed, n=2^s m with m odd, and p be any actual native prime divisor of 2^n+1 (ord_p(2)=2n). Put h=v_p(2^n+1), exactly the base-lift depth v_p(2^{2n}−1). Thus every genuinely native square owner has h≥2, with no lifted surplus. Let H→∞ be any real window parameter with 2H<m. There are absolute θ>0 and c_s>0 such that for all sufficiently large H depending only on s, uniformly every such n,p,h has at least c_s H^θ distinct actual rational source primes q with all of:
* q divides some same-shift actual 2^{n±2^s t}+1, H<t≤2H, t integer;
* q∤(2^n+1)(2^n−1) (outside BOTH central supports);
* ord_q(2)≥H^θ;
* ℓ_p(q)≠0 mod p^{h+1}, where ℓ_p(u)=log_p(u^{p−1})/(p−1).

In particular this is a pointwise polynomial fresh-rank source bank at every native plateau owner, not only the ordinary surplus-depth case. Relative nonzero principal log at p does NOT mean q is non-Wieferich to base 2. The same lower-rank-source count (without freshness in general) holds for native minus owners of 2^n−1, ord_p(2)=n, n>2.

## 1. Exact first detectable ratio on the plateau

Write N_j=2^j+1, E=N_n, η=E, ℓ_p(2)=p^h u with u∈Z_p^×. For 0<r<n, the two neighboring N_{n±r} are p-units: mod p, 2^n=−1 and 2^r≠1 because ord_p(2)=2n. The rational ratio satisfies the exact identity
N_(n+r)/N_(n−r)=−2^r (1−η 2^r/(2^r−1))/(1+η/(2^r−1)).
The correction factors are principal units of depth h; taking principal logs mod p^{h+1} gives
F(r):=ℓ_p(N_(n+r))−ℓ_p(N_(n−r)) ≡ r ℓ_p(2)−η (2^r+1)/(2^r−1) mod p^{h+1}.
Since 2^n=−1+η, n ℓ_p(2)=log_p(1−η)≡−η mod p^{h+1}. Therefore F(r) is divisible by p^h and
f(r):=F(r)/p^h mod p = u [r+n(2^r+1)/(2^r−1)] mod p.
All divisions by 2^r−1 in this expression are in F_p.

For a fixed positive difference d with r,r+d in (0,n), put a=2^r mod p and b=2^d mod p. The equality f(r+d)=f(r) implies
d(ba−1)(a−1)=2n a(b−1).
It is a nonzero quadratic in a with leading coefficient db nonzero since 0<d<n<p. Distinct r in this interval produce distinct a. Hence at most two r for any fixed d. In particular on r=2^s t with H<t≤2H, every fiber of f has size O(√H): unordered pairs within a given fiber have differences 2^s j for 1≤j≤H+1, each represented at most twice.

## 2. Rough opposite-color offsets and uniform activation

Choose a sufficiently small absolute θ>0 and set R=H^θ. Restrict t∈(H,2H] to the fixed odd residue t≡4−m mod8. Then
v_2(m+t)=2, v_2(m−t)=1,
and both m±t positive. Sieve these two numbers to avoid every odd prime ℓ<R. The forbidden classes for t modulo such a prime are ±m, with ν(ℓ)=1 when ℓ|m and ν(ℓ)=2 otherwise. This is the same uniform dimension-two sieve as the earlier lower-bank note: for squarefree odd d below sieve level, CRT gives (H/8)ν(d)/d+O(ν(d)), ν(d)≤τ(d); the Mertens product condition is uniform and
V_m(R)=∏_(3≤ℓ<R)(1−ν(ℓ)/ℓ)≫1/log²R.
Apply the fundamental lemma (Tao–Teräväinen, JEMS 2025, Lemma 5.1, https://content.ems.press/assets/public/full-texts/serials/jems/27/4/13625437/online/10.4171-jems-1404.pdf) to the sequence counting odd parts of (m+t)(m−t) in that progression. With level H^{1/2} and θ small, its relative error is bounded by 1/4 and summed CRT error O(H^{1/2}log H)=o(HV_m(R)). Thus the rough-offset set Σ has |Σ|≍HV_m(R)≫H/log²H uniformly in m, even if m/H grows arbitrarily fast.

For any positive e≥R whose odd prime factors are all ≥R, count t∈Σ with e|m+t or e|m−t. If e≤√H, write t=±m+ek for the appropriate sign, ignore parity, and run the same upper fundamental lemma on the k interval of length H/e (within an additive 1). At every odd ℓ<R the coefficient e is invertible and exactly ν(ℓ) forbidden residue classes remain, because the two expressions m±t vanish in one or two classes depending only on ℓ|2m. Use level (H/e)^{1/2}, with sieve parameter ≥1/(4θ), and uniform aggregate error O((H/e)^{1/2}log H)=o((H/e)V_m(R)). The count is O((H/e)V_m(R)) for each sign. For e>√H the raw count is at most H/e+1, which gives normalized activation probability O(log²H/√H)=o(1/R). Thus every such e has normalized activation probability O(1/R) on Σ, uniform in m.

## 3. Exact actual source extraction and freshness

For an odd prime q dividing a positive 2^j+1, put d_q=ord_q(2)=2 e_q. Then e_q|j and j/e_q odd, so v_2(e_q)=v_2(j). For our two neighboring rows j=2^s(m±t), this forces e_q=2^{s+2}d' for the plus-offset row or 2^{s+1}d' for the minus-offset row, with odd d' dividing m±t. If d'>1 then d'≥R and has no smaller odd prime factor, so the source's activation probability is O(1/R) by the bound for e=d' (which suffices). If d'=1, q divides the fixed Fermat seed F_{s+2}=2^{2^{s+2}}+1 or F_{s+1}. For H sufficiently large in terms of fixed s, R exceeds every prime factor of these two fixed seeds. Roughness then excludes q|m±t, and exact LTE shows its valuation on the appropriate neighbor is the constant v_q(F_{s+i}); it cannot divide the other neighbor because the two exponent colors differ. Thus all pure-dyadic rank sources together contribute a fixed principal-log difference C mod p^{h+1}, independent of t∈Σ.

Every source prime here is fresh, not merely the high-rank ones. Indeed a q dividing the central plus row has v_2(ord_q2)=s+1, and a q dividing the central minus row has v_2(ord_q2)≤s. All q dividing the plus-shift neighbors have v_2(ord_q2) equal to s+2 or s+3. This is a strict incompatibility, regardless of any odd common factors of m and t. In particular no q=p occurs.

Factor the actual two adjacent integers. Their principal-log difference F(2^s t) modulo p^{h+1} is the sum of valuation differences times ℓ_p(q). Let T consist of actual high-rank neighbor sources q (d'>1) with ℓ_p(q) nonzero modulo the displayed precision. If no q in T activates at an offset t∈Σ, the full F equals C. Since F is divisible by p^h, either this is impossible, or it implies f(2^s t)=C/p^h mod p. Only O(√H) offsets can lie in this one fiber. But |Σ|≫H/log²H, so all but o(|Σ|) have some q in T dividing an actual neighbor. Each such q has normalized activation probability O(1/R), and the union bound gives |T|≫R. These are genuine distinct primes and ord_q(2)=2^{s+i+1}d'≥R. This proves the theorem. It also gives the dichotomy that either ≫√H/log²H distinct active sources have their odd half-rank >√H or the moderate ones R≤d'≤√H satisfy ∑_{q}1/d'≫1.

## 4. Minus plateau variant and limits

For actual native p of M_n=2^n−1, ord_p(2)=n>2, h=v_p(M_n), write 2^n=1+η. For 0<r<n, both M_{n±r} are p-units, and their exact ratio is
−2^r (1+η 2^r/(2^r−1))/(1−η/(2^r−1)).
Here nℓ_p(2)≡η mod p^{h+1}, giving exactly the same polynomial ratio f(r) and collision bound (since r<n≤p−1). For d_q=ord_q2 dividing j=2^s(m±t), its odd part d' either is 1 or at least R. The latter has the same activation estimate. For pure powers of 2, q comes from the finite integers 2^{2^{s+1}}−1 and 2^{2^{s+2}}−1, and valuations on each neighbor are fixed by LTE and roughness after H sufficiently large in terms of s. Therefore the high-rank active minus-neighbor source count is the same. These minus-neighbor primes can share central factors, since smaller binary colors of order can divide the larger exponent colors. If m is prime, it cannot divide m±t for t∈(H,2H] with 2H<m, so high-rank d'>1 cannot occur from either central row (central odd order factor then equals m). Thus high-rank freshness holds also in this prime-multiplier minus case.

No upper bound on the possible central p; no claim that active q themselves are repeated or ordinary to their own base. This is a necessary marked original same-shift source constraint at the exact native plateau, with uniformity in the absolute owner's height and h, but constants can depend on the fixed color.


## 5. Uniform growing-color upgrade

The fixed-s qualification in the original theorem is unnecessary. The same conclusion holds with absolute implied constants for arbitrary s≥0, uniformly whenever H→∞ and 2H<m, even when s=s(m,p) grows. The only original point requiring fixed s was ensuring the two pure-dyadic seed supports were below R. Replace that step as follows.

For plus neighbors, every pure-dyadic rank q from seed F_{s+1} or F_{s+2} has exact valuation there equal to v_q(seed)+v_q(m±t), since the odd multiplier and q are odd. The first term is a constant for its designated sign (the opposite sign cannot contain it); absorb all such constant contributions into C. If q<R, its variable term is zero by roughness. For q≥R, its variable contribution requires q|m±t; its activation probability is O(1/R) using the earlier uniform bound for e=q (q has no prime factor below R). Include such variable pure-dyadic sources if their actual order d_q≥R, since they meet the desired lower-rank threshold; as before require their log nonzero mod p^{h+1}.

The remaining variable pure-dyadic sources have q≥R but d_q<R. For any such q, d_q is either 2^{s+2} or 2^{s+3}, and its seed has log size O(d_q)=O(R). At most two seed integers occur, so the total count of these q≥R is O(R/log R), simply by the product-of-distinct-primes bound. Their union of possible variable activations covers O(1/log R)=o(1) of Σ. Discard these offsets. For every remaining offset where no high-rank active q occurs (either nontrivial odd half-rank or variable high pure-dyadic rank), full F equals C. As before this can happen in at most O(√H) positions. Therefore high-rank active sources cover 1−o(1) of Σ, each with activation probability O(1/R), yielding ≫R distinct such sources, all fresh from both center signs by the binary order incompatibility. All constants now absolute.

The minus variant is identical. For d_q a power of 2, whenever d_q divides a neighboring exponent, its pure-dyadic baseline is constant on that neighbor color, and extra valuation is v_q(m±t), by LTE. Pure ranks d_q<R all divide 2^K, where 2^K is the largest power of two strictly below R. Their q divide the single integer 2^{2^K}−1 of log size O(R), so among q≥R only O(R/log R) are possible, disposed of by the same union estimate. For plus or minus, no need to bound the count of pure rank ≥R because all active variable such q already qualify. The previous reciprocal-mass alternative should in this growing-color setting use the activation modulus q for variable pure-dyadic sources, and d' for nontrivial odd-part sources; it is not claimed for the odd part of pure-dyadic rank. The asserted lower bound on distinct actual sources and their actual tame orders remains uniform.

The argument only uses H<m/2, not n comparable to m. It therefore works at every native plus plateau of arbitrary binary color, with a window that scales by the exact power of two in n, and has no restriction on central p or its depth.


## 6. True odd-rank supply at larger physical multiplier windows

Fix any ε∈(0,1/2). If m^{1/2+ε}≤H<m/2 and H→∞, the source bank can be required to have NONTRIVIAL odd rank part ≥H^θ; in particular every selected plus source has ord_q(2)≥2^s H^θ, uniformly arbitrary s. No seed-rank source is needed. The same true odd-order-part strengthening holds for the minus variant (with its earlier freshness qualification).

We show the offsets where ANY variable pure-dyadic source contributes occupy o(|Σ|). This follows uniformly for the entire available pure-dyadic rank family, not just the two plus seeds. Indeed for every pure rank e=2^k (k≥1), all q with ord_q(2)=e divide Φ_e(2)=2^{e/2}+1, an integer of log O(e), and satisfy q≡1 mod e. Any variable source has q dividing m+t or m−t, so q≤2m. For all q<R, roughness already excludes variability. Divide the rest at q=√H.

For R≤q≤√H the normalized activation is O(1/q) by the uniform upper sieve. At ranks e≤R, summing log masses over powers of 2 gives O(R), so the total reciprocal sum for q≥R is O(R/(R log R))=O(1/logR). At e>R, harmonic counting in the progression q≡1 mod e with q>1 and q≤2m gives total reciprocal sum ≤O((1+log m)/e) for each e; summing geometric ranks e>R gives O(logm/R)=o(1). Thus the union of the moderate-q activations is o(1).

For q>√H, raw normalized activation is O(log²H(1/q+1/H)). Bound the two sums separately. For ranks e≤E, the total log mass is O(E), hence the number of q>√H is O(E/logH) and reciprocal mass O(E/(√H log H)). For e>E, the harmonic progression bound summed over dyadic e gives O(logm/E). Choose E=H^{1/4}√(logH logm) (or any neighboring dyadic cutoff); the total high-q reciprocal sum is O(H^{−1/4}√(logm/logH))=o(1/log²H), because H≥m^{1/2+ε}. For number rather than reciprocal mass, the ranks above E yield O(m/E) candidate primes q≤2m by progression counting (positive multiples of e), and below E yield O(E/logH). Choose independently E=√(m logH) to get total number O(√(m/logH)). Dividing by H and multiplying by log²H tends to zero by the window assumption. These arguments allow any number of pure-dyadic ranks, are uniform in their maximum, and prove the high-q union activation o(1).

Discard all such offsets. The remaining sums from pure-dyadic sources are constant exactly as before, and the one-fiber collision bound excludes all but O(√H) offsets without an active source of nontrivial odd rank part. Hence ≫H^θ distinct active sources with that odd part ≥H^θ are forced by uniform activation. In plus rows their order is 2^{s+2}d' or 2^{s+3}d' and freshness follows exactly as before. For minus rows odd part d' divides m±t, and is nontrivial; if m prime this again excludes all central factors. This improves the pointwise theorem even when the central exponent has an extreme binary color, provided offsets explore at least a fixed power above the square-root scale of its odd multiplier.


## 7. Density-one odd multipliers: true odd-rank bank in arbitrarily short growing windows

Let A(X)→∞ be any prescribed positive function. For a density-one set of odd m in each dyadic range [X,2X], simultaneously for every window A(X)≤H<m/2 and every binary color s≥0, the conclusion of §6 holds: ≫H^θ active actual sources of nontrivial odd rank part ≥H^θ, in the two genuine neighbors. Thus the square-root multiplier-window threshold can be removed at density one, uniformly all growing colors and all actual native owners. Constants are absolute. This is an avoidance of variable pure-rank sources, not an assumption about their unknown factorization.

Let U be the set of all rational primes whose exact order of 2 is a positive power of 2. For any e=2^k, k≥1, primes of order e divide Φ_e(2) and equal 1+je with integer j≥1. Their number is O(e/log(2e)) by log mass and q>e. Hence their total reciprocal mass is at most e^{-1} times a harmonic sum of this many distinct positive j, i.e. O(log(2e)/e). Sharper tail: for e≤√R the total log mass over dyadic e is O(√R), so the reciprocal contribution of q≥R is O(√R/(R log R)); for e>√R sum O(log e/e) geometrically. Therefore
Σ_{q∈U,q≥R}1/q ≪ log(2R)/√R.
Also # {q∈U:q≤CX} ≪_C √(X/log X) for fixed C: for e≤E, sum O(e/log(2e)) over dyadic e to get O(E/log E); for e>E progression count gives O(X/E) after geometric summation. Choose E≈√(X log X). Both estimates are fully unconditional.

Fix a dyadic H0≥1 with H0≤X, and put R0=H0^θ. For m uniform among odd integers in [X,2X] and any fixed positive t≤4H0, consider the event that some q∈U with q≥R0 divides one of the NONZERO integers m±t. Such q≤6X. Each congruence has probability O(1/q+1/X), since q odd and the sample lies in a fixed parity class. The union bound and the preceding estimates give probability
≪ log(2R0)/√R0 + (X log X)^(−1/2).
By linearity of expectation, the expected number of t≤4H0 causing this event is at most H0 times this bound with absolute factor. Markov therefore shows that, except on a set of relative odd-m probability
O(log^4(2H0)/H0^{θ/2}+log^3(2X)/√X),
there are at most H0/log^3(2H0) such t. Sum over all dyadic H0 in [A(X)/2,X]. The first error sum tends to zero by a geometric/exponential tail in dyadic index, since A(X)→∞, and the second is O(log^4 X/√X)=o(1). So the stated event count bound holds simultaneously in all such dyadic scales for all but o(1) relative density of odd m.

For any actual real window H∈[A(X),m/2), choose H0≤H<2H0. The rough set Σ of §2 has ≫H/log²H offsets, all t≤4H0. The variable pure-rank factors that survive roughness require q∈U with q≥R=H^θ≥R0 dividing one of m±t. By the simultaneous raw event bound, only O(H/log³H)=o(|Σ|) offsets suffer any such factor. Discard them and repeat §6's fixed-baseline and fiber cover argument. All surviving active nontrivial odd ranks meet the threshold, with no pure-rank variation. Because the bad-m set was constructed without s,p,h, the conclusion is simultaneous across every color and every actual owner, even if these are chosen after m. Scaling by powers of two also gives density-one actual integer exponents for each fixed choice of A in dyadic multiplier scale, by finite-color summation and the geometric tail.
