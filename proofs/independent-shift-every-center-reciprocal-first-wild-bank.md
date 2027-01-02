# Every-center signed reciprocal first-owner wild bank at arbitrarily slow scale

2 January 2027. AI-assisted companion to the adaptive-scale fresh-source detector. The latter supplies nearby positive same-shift source rows on density-one centers. Here an offset exceeding the center permits a deterministic, EVERY-center bank, at the price of allowing one reciprocal signed sequence. No owner-height bound and no prime-center averaging. The technique also works for both plateau and surplus owner depths.

**Theorem.** Fix odd nonzero c, β∈(0,1/2). Let F(n)→∞ with F(n)≤n. For every sufficiently large integer n, every odd actual p|2^n+c with h=v_p(2^n+c) and D=ord_p2≥F(n), there exist ≫ (log F)^β/logloglog(10+F) distinct genuine fresh rational source primes q in physical integer rows
  P_v=2^{n+v}+c,        Q_v=1+c 2^{v−n},
where v ranges over primes in (V,2V] with V=n log n (rounded harmlessly), satisfying
* q∤(2^n+c)(2^n−c);
* d_q=ord_q2>(log F)^β;
* q occurs to its exact ACTUAL depth h_q=v_q(|P_v|) or v_q(|Q_v|) on the selected row, and
  v_p(h_q)+v_p(q^{p−1}−1)≤h.
Here Q_v is the integer-scaled negative-exponent shift 2^{n−v}+c, NOT generally a positive same-shift row. Each q in Q_v also divides some positive same-shift row 2^m+c to exactly h_q, by lifting exponent −(v−n) modulo ord_{q^{h_q+1}}2; no claim that m is a nearby exponent. In the homogeneous c=1 case both integer rows themselves are actual same-shift positive rows. This theorem is complementary to the all-height homogeneous rough bank (which is stronger in that native sector) and adaptive positive-neighbor density-one bank, not a squarefree-infinitude proof.

As D≥log p/log2, the same EVERY-center result is obtainable for every owner p≥G(n), for ANY G(n)→∞, by choosing F(n)=min(n,log G(n)/log2). The relative bound is h, not min(h,w_p) in the above-native surplus regime.

## 1. Eliminate common high-order contacts deterministically

Let T=(log F)^β. For large n both central signs 2^n±c are positive and nonzero. Ignore q=2 or q|c, which cannot divide the integer source rows (all odd and prime to c). If q divides a source row, use p-local rational notation 2^{n±v}+c: multiplication by 2^{v−n} for minus row does not alter q-valuations. If q divides both source rows, then 2^{2v}≡1 modq, and q divides one central sign since 2^v=±1. If q divides one source and either central sign, the same condition d_q|2v follows.

For any d_q>T≥3 with d_q|2v and v prime sufficiently large, necessarily d_q=v or 2v; hence each such high-rank q dividing the fixed central product can affect at most one prime v. Also q>d_q≥V. The number of these possible distinct central q is bounded by
   log((2^n+c)(2^n−c))/log V = O(n/log V),
since all are distinct prime divisors. The total prime offset count is ≍V/log V by PNT, so their contaminated fraction is O(n/V)=o(1). Delete all those v. On every remaining offset, every high-order source q is fresh from both central signs and belongs to just one of P_v,Q_v. This is deterministic and uniform in n, with no rank-distribution average or low-rank freeze needed. Low-order common factors are allowed in the palette below.

## 2. Small actual signed-depth palette, uniformly every center

For each q with d_q≤T, write w_q=v_q(2^{d_q}−1), and choose J_q≥1 minimal with q^{J_q}≥(log F)^4. Rank log mass gives number of these q O(T²), each q≤2^T. The actual congruence q^{w_q+J_q}|P_v or |Q_v| requires v in at most one class modulo d_q q^{J_q} for each sign (LTE; for Q_v use c a q-unit from q∤c, so equivalent power congruence). All moduli ≤exp(O(T+loglog F))=n^{o(1)}=V^{o(1)}. BT for prime v in (V,2V] and at most one prime in nonreduced classes yields total excluded fraction
 O(T² loglog(3T)/(log F)^4 + T² log V/V)=o(1)
uniformly every n, using φ(d_q q^{J_q})=φ(d_q)(q−1)q^{J_q−1}. Thus for remaining v each small-order q has both valuations below w_q+J_q, which is at most (log F)^{β+o(1)} by w_q log q≤d_q log2 and J_q=O(loglog F). The complete signed valuation vector on small-order q has at most exp(O(T² loglog F))=F^{o(1)} values. This palette is independent of owner p and h, and its cardinality bound uniform in every n.

## 3. Constant-plus-Möbius owner digit in the signed integer ratio

Fix any actual p of threshold D≥F. Exclude the at most one prime v with D|v, making both P_v and Q_v p-units. For h=v_p(2^n+c)≥1, let A=(2^n+c)/p^h modp nonzero, z=2^v mod p^{h+1}. By the first-missing-digit ratio expansion in the native-plateau proof (valid for all h≥1, not using w_p there),
 (2^{n+v}+c)/(2^{n-v}+c) ≡ −z[1+p^h A/c*(z+1)/(1−z)] mod p^{h+1}.
Since Q_v=2^{v−n}(2^{n−v}+c), the ACTUAL integer ratio is consequently
 P_v/Q_v ≡ −2^n [1+p^h A/c*(z+1)/(1−z)] mod p^{h+1}.          (1)
The linear offset term from the base-two log has canceled exactly against the denominator scaling. Thus unlike two positive-neighbor exponents, here no collision polynomial with a linear v term is necessary.

Take cyclic unit logs b_x for a generator mod p^{h+1} and project modulo p^h. The sign of Q_v if c<0 is harmless in this p-primary projection, since log of −1 vanishes. From (1) we get
 ∑_q [v_q(|P_v|)−v_q(|Q_v|)] b_q
     ≡ n b_2 + p^{h−1} B (2^v+1)/(1−2^v) mod p^h,
with B∈F_p^* since A/c nonzero and order-p kernel log map nonzero. The right side is an injective function of the class v modulo D wherever z≠1, by the Möbius map on F_p\{1}. This remains true for any relation between h and w_p: the first term is constant, even if its p-adic valuation is small.

If all high-order terms vanished modulo p^h, the target would be one of F^{o(1)} palette values from §2. By injectivity, v must belong to at most F^{o(1)} classes mod D. When D≤√V BT counts these reduced classes (nonreduced ones contain at most one prime each), giving relative count O(F^{o(1)}(1/φ(D)+logV/V))=o(1) since D≥F and F≤n. For D>√V raw counting gives relative O(F^{o(1)}logV/√V)=o(1). Thus all but o(1) prime v produce some high-order source q with weighted log term nonzero modulo p^h. From §1 it is genuinely fresh, belongs to one physical integer row and contributes ±h_q b_q. Exact LTE/cyclic order at p^{h+1} gives v_p(h_q)+v_p(q^{p−1}−1)≤h as in the native-plateau proof.

Each selected q has d_q>T and actual occurrence means v lies in one phase mod d_q per sign. BT at d_q≤√V and raw otherwise give activation fraction O(loglog(3T)/T), yielding ≫T/loglog(3T) distinct q. All deletion and palette bounds uniform every n, and owner-dependent mark bound uniform every p,h, so the result holds simultaneously. This EVERY-center signed reciprocal bank avoids the initial common-contact and low-depth averages completely by choosing offsets V/n→∞, with the unavoidable caveat that the second source row is the scaled reciprocal family.
